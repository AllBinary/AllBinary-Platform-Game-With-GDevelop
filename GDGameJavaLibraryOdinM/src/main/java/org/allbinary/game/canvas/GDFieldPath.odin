// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.Arrays
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDMarchingField
// jimport org.allbinary.game.layer.GDPrimitiveDrawing

// jclass GDFieldPath extends Object
// jfield GDFieldPath width height minimumLength x y count frame length start vertex done drawing hitX hitY
// jref GDFieldPath x y
// jprivate GDFieldPath append_2
// jprivate GDFieldPath crossed_0
GDFieldPath__sinit: i64 = 0;
GDFieldPath__clinit :: proc() -> i64 {
    if GDFieldPath__sinit != 0 { return jr_classInitAgain(GDFieldPath__sinit, "org.allbinary.game.canvas.GDFieldPath"); }
    GDFieldPath__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDFieldPath__sinit = 2; }
    return 0;
}
GDFieldPath__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDFieldPath__uset_x(this, jr_newArray(32));
    jr_tpop(jfm);
    GDFieldPath__uset_y(this, jr_newArray(32));
    jr_tpop(jfm);
    GDFieldPath__uset_frame(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDFieldPath__init_3 :: proc(this: i64, p_width: i64, p_height: i64, p_minimumLength: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_minimumLength: i64 = p_minimumLength;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDFieldPath__initFields(this);
    jfm := jr_enter();
        GDFieldPath__uset_width(this, jr_dmax(jd(1.0), l_width));
        jr_tpop(jfm);
        GDFieldPath__uset_height(this, jr_dmax(jd(1.0), l_height));
        jr_tpop(jfm);
        GDFieldPath__uset_minimumLength(this, l_minimumLength);
        jr_tpop(jfm);
    return 0;
}
GDFieldPath__new_3 :: proc(p_width: i64, p_height: i64, p_minimumLength: i64) -> i64 {
    if GDFieldPath__sinit != 1 { GDFieldPath__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDFieldPath, jsize_GDFieldPath);
    GDFieldPath__init_3(this, p_width, p_height, p_minimumLength);
    if jexc != 0 { return 0; }
    return this;
}
GDFieldPath__m_append_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDFieldPath__uget_count(this) == (jx(jr_alen(GDFieldPath__uget_x(this))) or_break jbody))), jfm) {
            GDFieldPath__uset_x(this, (jx(Arrays__s_copyOf_2(GDFieldPath__uget_x(this), ji(GDFieldPath__uget_count(this) * 2))) or_break jbody));
            jr_tpop(jfm);
            GDFieldPath__uset_y(this, (jx(Arrays__s_copyOf_2(GDFieldPath__uget_y(this), ji(GDFieldPath__uget_count(this) * 2))) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(GDFieldPath__uget_count(this) > 0)), jfm) {
            GDFieldPath__uset_length(this, jd(jf(GDFieldPath__uget_length(this)) + jf(Math__s_hypot_2(jd(jf(jr_aget(GDFieldPath__uget_x(this), ji(GDFieldPath__uget_count(this) - 1))) - jf(l_x)), jd(jf((jx(jr_aget(GDFieldPath__uget_y(this), ji(GDFieldPath__uget_count(this) - 1))) or_break jbody)) - jf(l_y))))));
            jr_tpop(jfm);
        }
        jr_aset(GDFieldPath__uget_x(this), GDFieldPath__uget_count(this), l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(GDFieldPath__uget_y(this), GDFieldPath__uget_count(this), l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDFieldPath__uset_count(this, ji(GDFieldPath__uget_count(this) + 1));
        jr_tpop(jfm);
    }
    return 0;
}
GDFieldPath__m_reset_3 :: proc(this: i64, p_down: i64, p_x: i64, p_y: i64) -> i64 {
    l_down: i64 = p_down;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        GDFieldPath__uset_start(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_vertex(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_done(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_drawing(this, l_down);
        jr_tpop(jfm);
        GDFieldPath__uset_count(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_length(this, jd(0.0));
        jr_tpop(jfm);
        if jr_tv(jt(l_down), jfm) {
            jm_append_2(this, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDFieldPath__m_step_4 :: proc(this: i64, p_frame: i64, p_down: i64, p_x: i64, p_y: i64) -> i64 {
    l_frame: i64 = p_frame;
    l_down: i64 = p_down;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(GDFieldPath__uget_frame(this) == l_frame)), jfm) {
            { return 0; }
        }
        GDFieldPath__uset_frame(this, l_frame);
        jr_tpop(jfm);
        GDFieldPath__uset_start(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_vertex(this, 0);
        jr_tpop(jfm);
        GDFieldPath__uset_done(this, 0);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jnot(GDFieldPath__uget_drawing(this))) && jt(l_down))), jfm) {
            jm_reset_3(this, 1, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDFieldPath__uset_start(this, 1);
            jr_tpop(jfm);
        } else if jr_tv(jt(GDFieldPath__uget_drawing(this)), jfm) {
            l_last: i64 = ji(GDFieldPath__uget_count(this) - 1);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jf(Math__s_floor_1(jd(jf(l_x) / jf(GDFieldPath__uget_width(this))))) != jf(Math__s_floor_1(jd(jf((jx(jr_aget(GDFieldPath__uget_x(this), l_last)) or_break jbody)) / jf(GDFieldPath__uget_width(this))))))) || jt(jb(jf(Math__s_floor_1(jd(jf(l_y) / jf(GDFieldPath__uget_height(this))))) != jf(Math__s_floor_1(jd(jf((jx(jr_aget(GDFieldPath__uget_y(this), l_last)) or_break jbody)) / jf(GDFieldPath__uget_height(this))))))))), jfm) {
                jm_append_2(this, l_x, l_y);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDFieldPath__uset_vertex(this, 1);
                jr_tpop(jfm);
            }
            if jr_tv(jt(jnot(l_down)), jfm) {
                GDFieldPath__uset_drawing(this, 0);
                jr_tpop(jfm);
                GDFieldPath__uset_done(this, jb(jf(GDFieldPath__uget_length(this)) >= jf(GDFieldPath__uget_minimumLength(this))));
                jr_tpop(jfm);
                GDFieldPath__uset_vertex(this, 0);
                jr_tpop(jfm);
            }
        }
        { return 1; }
    }
    return 0;
}
GDFieldPath__m_condition_1 :: proc(this: i64, p_type: i64) -> i64 {
    l_type: i64 = p_type;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::PathIsStarted"))) or_break jbody)), jfm) {
            { return jr_tv(GDFieldPath__uget_start(this), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::VertexIsAdded"))) or_break jbody)), jfm) {
            { return jr_tv(GDFieldPath__uget_vertex(this), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::PathIsDone"))) or_break jbody)), jfm) {
            { return jr_tv(GDFieldPath__uget_done(this), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::IsDrawingPath"))) or_break jbody)), jfm) {
            { return jr_tv(GDFieldPath__uget_drawing(this), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::PathIsLongEnough"))) or_break jbody)), jfm) {
            { return jr_tv(jb(jf(GDFieldPath__uget_length(this)) >= jf(GDFieldPath__uget_minimumLength(this))), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::HasIntersection"))) or_break jbody)), jfm) {
            { return jr_tv(jm_crossed_0(this), jfm); }
        }
        { return 0; }
    }
    return 0;
}
GDFieldPath__m_crossed_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        l_last: i64 = ji(GDFieldPath__uget_count(this) - 1);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_last < 3)), jfm) {
            { return 0; }
        }
        l_ax: i64 = jr_aget(GDFieldPath__uget_x(this), ji(l_last - 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_ay: i64 = jr_aget(GDFieldPath__uget_y(this), ji(l_last - 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dx: i64 = jd(jf(jr_aget(GDFieldPath__uget_x(this), l_last)) - jf(l_ax));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jd(jf(jr_aget(GDFieldPath__uget_y(this), l_last)) - jf(l_ay));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < ji(l_last - 1))), jfm) { break; }
            l_ex: i64 = jd(jf(jr_aget(GDFieldPath__uget_x(this), l_i)) - jf(jr_aget(GDFieldPath__uget_x(this), ji(l_i - 1))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_ey: i64 = jd(jf(jr_aget(GDFieldPath__uget_y(this), l_i)) - jf(jr_aget(GDFieldPath__uget_y(this), ji(l_i - 1))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_divisor: i64 = jd(jf(jd(jf(l_dx) * jf(l_ey))) - jf(jd(jf(l_dy) * jf(l_ex))));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_divisor) == jf(jd(0.0)))), jfm) {
                { continue; }
            }
            l_ux: i64 = jd(jf(jr_aget(GDFieldPath__uget_x(this), ji(l_i - 1))) - jf(l_ax));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_uy: i64 = jd(jf(jr_aget(GDFieldPath__uget_y(this), ji(l_i - 1))) - jf(l_ay));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_t: i64 = jd(jf((jd(jf(jd(jf(l_ux) * jf(l_ey))) - jf(jd(jf(l_uy) * jf(l_ex)))))) / jf(l_divisor));
            jr_tpop(jfm);
            l_u: i64 = jd(jf((jd(jf(jd(jf(l_ux) * jf(l_dy))) - jf(jd(jf(l_uy) * jf(l_dx)))))) / jf(l_divisor));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_t) >= jf(jd(0.0)))) && jt(jb(jf(l_t) <= jf(jd(1.0)))))) && jt(jb(jf(l_u) >= jf(jd(0.0)))))) && jt(jb(jf(l_u) <= jf(jd(1.0)))))), jfm) {
                GDFieldPath__uset_hitX(this, jd(jf(l_ax) + jf(jd(jf(l_t) * jf(l_dx)))));
                jr_tpop(jfm);
                GDFieldPath__uset_hitY(this, jd(jf(l_ay) + jf(jd(jf(l_t) * jf(l_dy)))));
                jr_tpop(jfm);
                { return 1; }
            }
            }
        }
        { return 0; }
    return 0;
}
GDFieldPath__m_intersects_3 :: proc(this: i64, p_field: i64, p_x: i64, p_y: i64) -> i64 {
    l_field: i64 = p_field;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_2 := true;
            for {
                if !jfirst_2 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_2 = false;
                if !jr_tv(jt(jb(l_i <= GDFieldPath__uget_count(this))), jfm) { break; }
            l_px: i64 = (l_x if jt(jb(l_i == GDFieldPath__uget_count(this))) else jr_aget(GDFieldPath__uget_x(this), l_i));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_py: i64 = (l_y if jt(jb(l_i == GDFieldPath__uget_count(this))) else jr_aget(GDFieldPath__uget_y(this), l_i));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_contains_2(l_field, l_px, l_py)) or_break jbody)), jfm) {
                GDFieldPath__uset_hitX(this, l_px);
                jr_tpop(jfm);
                GDFieldPath__uset_hitY(this, l_py);
                jr_tpop(jfm);
                { return 1; }
            }
            }
        }
        { return 0; }
    }
    return 0;
}
GDFieldPath__m_deposit_1 :: proc(this: i64, p_field: i64) -> i64 {
    l_field: i64 = p_field;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < GDFieldPath__uget_count(this))), jfm) { break; }
            jm_stroke_7(l_field, jr_aget(GDFieldPath__uget_x(this), ji(l_i - 1)), jr_aget(GDFieldPath__uget_y(this), ji(l_i - 1)), jr_aget(GDFieldPath__uget_x(this), l_i), (jx(jr_aget(GDFieldPath__uget_y(this), l_i)) or_break jbody), jd(10.0), jd(1.5), 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDFieldPath__m_display_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jb(jisa(jclass((jx(jgetf_primitiveDrawing(l_layer)) or_break jbody)), jcid_GDPrimitiveDrawing))))), jfm) {
            { return 0; }
        }
        l_painter: i64 = jr_own(jgetf_primitiveDrawing(l_layer)); defer jr_ldrop(&l_painter);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clearShapes_0(l_painter);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot(GDFieldPath__uget_drawing(this))), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i <= GDFieldPath__uget_count(this))), jfm) { break; }
            l_px: i64 = (l_x if jt(jb(l_i == GDFieldPath__uget_count(this))) else jr_aget(GDFieldPath__uget_x(this), l_i));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_py: i64 = (l_y if jt(jb(l_i == GDFieldPath__uget_count(this))) else jr_aget(GDFieldPath__uget_y(this), l_i));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_draw_6(l_painter, 0, ji(jr_d2i((jx(jr_aget(GDFieldPath__uget_x(this), ji(l_i - 1))) or_break jbody)) - jm_getXP_0(l_layer)), ji(jr_d2i((jx(jr_aget(GDFieldPath__uget_y(this), ji(l_i - 1))) or_break jbody)) - (jx(jm_getYP_0(l_layer)) or_break jbody)), ji(jr_d2i(l_px) - (jx(jm_getXP_0(l_layer)) or_break jbody)), ji(jr_d2i(l_py) - (jx(jm_getYP_0(l_layer)) or_break jbody)), 4);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}

