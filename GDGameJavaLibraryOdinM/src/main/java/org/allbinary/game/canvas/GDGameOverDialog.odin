// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDGameOverDialog extends Object
// jfield GDGameOverDialog header highScore retry maximum bounds ready scoreLabel challenge
// jref GDGameOverDialog header highScore retry bounds scoreLabel challenge
GDGameOverDialog__sinit: i64 = 0;
GDGameOverDialog__sv_EMPTY: i64 = 0;
GDGameOverDialog__sget_EMPTY :: proc() -> i64 { if GDGameOverDialog__sinit != 1 { GDGameOverDialog__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGameOverDialog__sv_EMPTY); }
GDGameOverDialog__sset_EMPTY :: proc(v: i64) -> i64 { if GDGameOverDialog__sinit != 1 { GDGameOverDialog__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGameOverDialog__sv_EMPTY, v); return v; }
GDGameOverDialog__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDGameOverDialog__sv_EMPTY, GDGameOverDialog__new_5(jr_str(""), jr_str(""), jr_str(""), 0, jr_newArray(0)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGameOverDialog__clinit :: proc() -> i64 {
    if GDGameOverDialog__sinit != 0 { return jr_classInitAgain(GDGameOverDialog__sinit, "org.allbinary.game.canvas.GDGameOverDialog"); }
    GDGameOverDialog__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDGameOverDialog__sinit = 2; return 0; }
    GDGameOverDialog__sbody();
    if jexc != 0 { GDGameOverDialog__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDGameOverDialog__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGameOverDialog__uset_scoreLabel(this, jr_str(""));
    jr_tpop(jfm);
    GDGameOverDialog__uset_challenge(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDGameOverDialog__init_5 :: proc(this: i64, p_header: i64, p_highScore: i64, p_retry: i64, p_maximum: i64, p_bounds: i64) -> i64 {
    l_header: i64 = p_header;
    l_highScore: i64 = p_highScore;
    l_retry: i64 = p_retry;
    l_maximum: i64 = p_maximum;
    l_bounds: i64 = p_bounds;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGameOverDialog__initFields(this);
    jfm := jr_enter();
        GDGameOverDialog__uset_header(this, l_header);
        jr_tpop(jfm);
        GDGameOverDialog__uset_highScore(this, l_highScore);
        jr_tpop(jfm);
        GDGameOverDialog__uset_retry(this, l_retry);
        jr_tpop(jfm);
        GDGameOverDialog__uset_maximum(this, l_maximum);
        jr_tpop(jfm);
        GDGameOverDialog__uset_bounds(this, l_bounds);
        jr_tpop(jfm);
    return 0;
}
GDGameOverDialog__new_5 :: proc(p_header: i64, p_highScore: i64, p_retry: i64, p_maximum: i64, p_bounds: i64) -> i64 {
    if GDGameOverDialog__sinit != 1 { GDGameOverDialog__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGameOverDialog, jsize_GDGameOverDialog);
    GDGameOverDialog__init_5(this, p_header, p_highScore, p_retry, p_maximum, p_bounds);
    if jexc != 0 { return 0; }
    return this;
}
GDGameOverDialog__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDGameOverDialog__uset_ready(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDGameOverDialog__m_setScore_1 :: proc(this: i64, p_score: i64) -> i64 {
    l_score: i64 = p_score;
    jfm := jr_enter();
        GDGameOverDialog__uset_scoreLabel(this, jr_concat(jr_concat(jr_str("You got "), jr_strOfLong(l_score)), jr_str(" points!")));
        jr_tpop(jfm);
        GDGameOverDialog__uset_challenge(this, (jr_concat(jr_concat(jr_str("Can you get "), jr_strOfLong(GDGameOverDialog__uget_maximum(this))), jr_str(" points?")) if jt(jb(l_score < GDGameOverDialog__uget_maximum(this))) else GDGameOverDialog__uget_highScore(this)));
        jr_tpop(jfm);
        GDGameOverDialog__uset_ready(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDGameOverDialog__m_retryClicked_2 :: proc(this: i64, p_state: i64, p_layer: i64) -> i64 {
    l_state: i64 = p_state;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jb(jt(GDGameOverDialog__uget_ready(this)) && jt((jx(jm_isVisible_0(l_layer)) or_break jbody)))) && jt(jb(jm_titleHit_2(l_state, l_layer, GDGameOverDialog__uget_bounds(this)) == 0))), jfm); }
    }
    return 0;
}
GDGameOverDialog__m_paint_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jnot(GDGameOverDialog__uget_ready(this))) || jt(jb(l_width <= 0)))) || jt(jb(l_height <= 0)))) || jt(jb((jx(jr_aget(GDGameOverDialog__uget_bounds(this), 0)) or_break jbody) <= 0)))) || jt(jb((jx(jr_aget(GDGameOverDialog__uget_bounds(this), 1)) or_break jbody) <= 0)))), jfm) {
            { return 0; }
        }
        l_font: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_1: {
        jtry_1: {
            l_center: i64 = ji(l_x + jidiv(l_width, 2));
            jr_tpop(jfm);
            GDSettingsDialog__s_box_6(l_graphics, l_x, l_y, l_width, l_height, 0x20213b);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), jr_lmax(12, jidiv(l_height, 11)))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            GDSettingsDialog__s_center_4(l_graphics, GDGameOverDialog__uget_header(this), l_center, ji(l_y + jidiv(l_height, 4)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), jr_lmax(10, jidiv(l_height, 16)))) or_break jtry_1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            GDSettingsDialog__s_center_4(l_graphics, GDGameOverDialog__uget_scoreLabel(this), l_center, ji(l_y + jidiv(ji(l_height * 2), 5)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            GDSettingsDialog__s_center_4(l_graphics, GDGameOverDialog__uget_challenge(this), l_center, ji(l_y + jidiv(ji(l_height * 3), 5)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_left: i64 = ji(l_x + jidiv(ji(jr_aget(GDGameOverDialog__uget_bounds(this), 2) * l_width), jr_aget(GDGameOverDialog__uget_bounds(this), 0)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_top: i64 = ji(l_y + jidiv(ji(jr_aget(GDGameOverDialog__uget_bounds(this), 3) * l_height), jr_aget(GDGameOverDialog__uget_bounds(this), 1)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_w: i64 = jidiv(ji(jr_aget(GDGameOverDialog__uget_bounds(this), 4) * l_width), jr_aget(GDGameOverDialog__uget_bounds(this), 0));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            l_h: i64 = jidiv(ji(jr_aget(GDGameOverDialog__uget_bounds(this), 5) * l_height), jr_aget(GDGameOverDialog__uget_bounds(this), 1));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            GDSettingsDialog__s_box_6(l_graphics, l_left, l_top, l_w, l_h, 0x783ac2);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
            GDSettingsDialog__s_center_4(l_graphics, GDGameOverDialog__uget_retry(this), ji(l_left + jidiv(l_w, 2)), ji(l_top + jidiv(l_h, 2)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_1; }
        }
        }
        if true {
            jsave_1 := jr_excTake(); defer jr_ldrop(&jsave_1); jr_tpop(jfm);
            jm_setFont_1(l_graphics, l_font);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_1; jsave_1 = 0; }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

