// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDTitleMenu extends Object
// jfield GDTitleMenu horizontal keyboard names disabled bounds selected clicked lastFrame focused initialized initialVisibility
// jref GDTitleMenu names disabled bounds clicked
// jprivate GDTitleMenu move_1
GDTitleMenu__sinit: i64 = 0;
GDTitleMenu__sv_EMPTY: i64 = 0;
GDTitleMenu__sget_EMPTY :: proc() -> i64 { if GDTitleMenu__sinit != 1 { GDTitleMenu__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDTitleMenu__sv_EMPTY); }
GDTitleMenu__sset_EMPTY :: proc(v: i64) -> i64 { if GDTitleMenu__sinit != 1 { GDTitleMenu__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDTitleMenu__sv_EMPTY, v); return v; }
GDTitleMenu__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDTitleMenu__sv_EMPTY, GDTitleMenu__new_4(0, 0, jr_newArrayR(0), jr_newArray(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDTitleMenu__clinit :: proc() -> i64 {
    if GDTitleMenu__sinit != 0 { return jr_classInitAgain(GDTitleMenu__sinit, "org.allbinary.game.canvas.GDTitleMenu"); }
    GDTitleMenu__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTitleMenu__sinit = 2; return 0; }
    GDTitleMenu__sbody();
    if jexc != 0 { GDTitleMenu__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDTitleMenu__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDTitleMenu__uset_clicked(this, jr_str(""));
    jr_tpop(jfm);
    GDTitleMenu__uset_lastFrame(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDTitleMenu__init_4 :: proc(this: i64, p_horizontal: i64, p_keyboard: i64, p_names: i64, p_bounds: i64) -> i64 {
    l_horizontal: i64 = p_horizontal;
    l_keyboard: i64 = p_keyboard;
    l_names: i64 = p_names;
    l_bounds: i64 = p_bounds;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTitleMenu__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDTitleMenu__uset_horizontal(this, l_horizontal);
        jr_tpop(jfm);
        GDTitleMenu__uset_keyboard(this, l_keyboard);
        jr_tpop(jfm);
        GDTitleMenu__uset_names(this, l_names);
        jr_tpop(jfm);
        GDTitleMenu__uset_disabled(this, (jx(jr_newArray(jr_alen(l_names))) or_break jbody));
        jr_tpop(jfm);
        GDTitleMenu__uset_bounds(this, l_bounds);
        jr_tpop(jfm);
    }
    return 0;
}
GDTitleMenu__new_4 :: proc(p_horizontal: i64, p_keyboard: i64, p_names: i64, p_bounds: i64) -> i64 {
    if GDTitleMenu__sinit != 1 { GDTitleMenu__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTitleMenu, jsize_GDTitleMenu);
    GDTitleMenu__init_4(this, p_horizontal, p_keyboard, p_names, p_bounds);
    if jexc != 0 { return 0; }
    return this;
}
GDTitleMenu__m_clicked_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDTitleMenu__uget_clicked(this), jfm); }
    return 0;
}
GDTitleMenu__m_move_1 :: proc(this: i64, p_step: i64) -> i64 {
    l_step: i64 = p_step;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDTitleMenu__uget_names(this))) or_break jbody))), jfm) { break; }
            GDTitleMenu__uset_selected(this, (jx(jirem((ji(ji(GDTitleMenu__uget_selected(this) + l_step) + jr_alen(GDTitleMenu__uget_names(this)))), jr_alen(GDTitleMenu__uget_names(this)))) or_break jbody));
            jr_tpop(jfm);
            if jr_tv(jt(jnot((jx(jr_aget(GDTitleMenu__uget_disabled(this), GDTitleMenu__uget_selected(this))) or_break jbody))), jfm) {
                { break; }
            }
            }
        }
    }
    return 0;
}
GDTitleMenu__m_enable_2 :: proc(this: i64, p_name: i64, p_enabled: i64) -> i64 {
    l_name: i64 = p_name;
    l_enabled: i64 = p_enabled;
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
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDTitleMenu__uget_names(this))) or_break jbody))), jfm) { break; }
            if jr_tv(jt((jx(jm_equals_1((jx(jr_aget(GDTitleMenu__uget_names(this), l_i)) or_break jbody), l_name)) or_break jbody)), jfm) {
                jr_aset(GDTitleMenu__uget_disabled(this), l_i, jnot(l_enabled));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jnot(l_enabled)) && jt(jb(GDTitleMenu__uget_selected(this) == l_i)))), jfm) {
                    jm_move_1(this, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            }
        }
    }
    return 0;
}
GDTitleMenu__m_show_2 :: proc(this: i64, p_layer: i64, p_visible: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_visible: i64 = p_visible;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot(GDTitleMenu__uget_initialized(this))), jfm) {
            GDTitleMenu__uset_initialVisibility(this, l_visible);
            jr_tpop(jfm);
            GDTitleMenu__uset_initialized(this, 1);
            jr_tpop(jfm);
        }
        jm_setVisible_1(l_layer, l_visible);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDTitleMenu__uset_clicked(this, jr_str(""));
        jr_tpop(jfm);
        GDTitleMenu__uset_focused(this, 0);
        jr_tpop(jfm);
        GDTitleMenu__uset_selected(this, 0);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDTitleMenu__uget_disabled(this))) or_break jbody) > 0)) && jt((jx(jr_aget(GDTitleMenu__uget_disabled(this), 0)) or_break jbody)))), jfm) {
            jm_move_1(this, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTitleMenu__m_reset_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        GDTitleMenu__uset_lastFrame(this, (-1));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDTitleMenu__uget_disabled(this))) or_break jbody))), jfm) { break; }
            jr_aset(GDTitleMenu__uget_disabled(this), l_i, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_show_2(this, l_layer, GDTitleMenu__uget_initialVisibility(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTitleMenu__m_input_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_isVisible_0(l_layer)) or_break jbody))) || jt(jb((jx(jr_alen(GDTitleMenu__uget_names(this))) or_break jbody) == 0)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(GDTitleMenu__uget_lastFrame(this) == (jx(jm_frameIndex_0(l_state)) or_break jbody))), jfm) {
            { return jr_tv(jnot(jm_isEmpty_0(GDTitleMenu__uget_clicked(this))), jfm); }
        }
        GDTitleMenu__uset_lastFrame(this, (jx(jm_frameIndex_0(l_state)) or_break jbody));
        jr_tpop(jfm);
        GDTitleMenu__uset_clicked(this, jr_str(""));
        jr_tpop(jfm);
        l_hit: i64 = jm_titleHit_2(l_state, l_layer, GDTitleMenu__uget_bounds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_hit >= 0)) && jt(jnot((jx(jr_aget(GDTitleMenu__uget_disabled(this), l_hit)) or_break jbody))))), jfm) {
            GDTitleMenu__uset_selected(this, l_hit);
            jr_tpop(jfm);
            GDTitleMenu__uset_focused(this, 1);
            jr_tpop(jfm);
            GDTitleMenu__uset_clicked(this, (jx(jr_aget(GDTitleMenu__uget_names(this), l_hit)) or_break jbody));
            jr_tpop(jfm);
        } else if jr_tv(jt(GDTitleMenu__uget_keyboard(this)), jfm) {
            l_next: i64 = jb(jt((jx(jm_justPressed_1(l_state, (jr_str("Right") if jt(GDTitleMenu__uget_horizontal(this)) else jr_str("Down")))) or_break jbody)) || jt(jm_justPressed_1(l_state, (jr_str("d") if jt(GDTitleMenu__uget_horizontal(this)) else jr_str("s")))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_previous: i64 = jb(jt((jx(jm_justPressed_1(l_state, (jr_str("Left") if jt(GDTitleMenu__uget_horizontal(this)) else jr_str("Up")))) or_break jbody)) || jt(jm_justPressed_1(l_state, (jr_str("a") if jt(GDTitleMenu__uget_horizontal(this)) else jr_str("w")))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(l_next) || jt(l_previous))), jfm) {
                jm_move_1(this, (1 if jt(l_next) else (-1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDTitleMenu__uset_focused(this, 1);
                jr_tpop(jfm);
            }
            if jr_tv(jt(jb(jt(jnot((jx(jr_aget(GDTitleMenu__uget_disabled(this), GDTitleMenu__uget_selected(this))) or_break jbody))) && jt((jb(jt((jx(jm_justPressed_1(l_state, jr_str("Return"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("Space"))) or_break jbody))))))), jfm) {
                GDTitleMenu__uset_clicked(this, (jx(jr_aget(GDTitleMenu__uget_names(this), GDTitleMenu__uget_selected(this))) or_break jbody));
                jr_tpop(jfm);
            }
        }
        { return jr_tv(jnot(jm_isEmpty_0(GDTitleMenu__uget_clicked(this))), jfm); }
    }
    return 0;
}
GDTitleMenu__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDTitleMenu__uget_names(this))) or_break jbody))), jfm) { break; }
            l_index: i64 = ji(2 + ji(4 * l_i));
            jr_tpop(jfm);
            l_left: i64 = ji(l_x + jr_aget(GDTitleMenu__uget_bounds(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = ji(l_y + jr_aget(GDTitleMenu__uget_bounds(this), ji(l_index + 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_width: i64 = jr_aget(GDTitleMenu__uget_bounds(this), ji(l_index + 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = jr_aget(GDTitleMenu__uget_bounds(this), ji(l_index + 3));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jr_aget(GDTitleMenu__uget_disabled(this), l_i)) or_break jbody)), jfm) {
                jm_setColor_1(l_graphics, 0x393939);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_row: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_row = ji(l_row + 3); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_row < l_height)), jfm) { break; }
                    jm_fillRect_4(l_graphics, l_left, ji(l_top + l_row), l_width, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            } else if jr_tv(jt(jb(jt(GDTitleMenu__uget_focused(this)) && jt(jb(l_i == GDTitleMenu__uget_selected(this))))), jfm) {
                jm_setColor_1(l_graphics, 0xffffff);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_drawRect_4(l_graphics, ji(l_left - 2), ji(l_top - 2), ji(l_width + 3), ji(l_height + 3));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
    }
    return 0;
}

