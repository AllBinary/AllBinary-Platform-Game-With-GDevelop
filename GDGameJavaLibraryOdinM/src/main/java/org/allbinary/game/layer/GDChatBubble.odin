// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics

// jclass GDChatBubble extends Object
// jfield GDChatBubble background tag message title lines x y width height style nameStyle nameLayers pixels heading
// jref GDChatBubble message title lines style nameStyle nameLayers pixels heading
// jprivate GDChatBubble fallback_1
GDChatBubble__sinit: i64 = 0;
GDChatBubble__sv_NONE: i64 = 0;
GDChatBubble__sget_NONE :: proc() -> i64 { if GDChatBubble__sinit != 1 { GDChatBubble__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDChatBubble__sv_NONE); }
GDChatBubble__sset_NONE :: proc(v: i64) -> i64 { if GDChatBubble__sinit != 1 { GDChatBubble__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDChatBubble__sv_NONE, v); return v; }
GDChatBubble__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDChatBubble__sv_NONE, GDChatBubble__new_2(jr_str("255;255;255"), jr_str("")));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDChatBubble__clinit :: proc() -> i64 {
    if GDChatBubble__sinit != 0 { return jr_classInitAgain(GDChatBubble__sinit, "org.allbinary.game.layer.GDChatBubble"); }
    GDChatBubble__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDChatBubble__sinit = 2; return 0; }
    GDChatBubble__sbody();
    if jexc != 0 { GDChatBubble__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDChatBubble__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDChatBubble__uset_message(this, jr_str(""));
    jr_tpop(jfm);
    GDChatBubble__uset_title(this, jr_str(""));
    jr_tpop(jfm);
    GDChatBubble__uset_lines(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDChatBubble__uset_style(this, GDRichText__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDChatBubble__uset_nameStyle(this, GDRichText__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDChatBubble__uset_nameLayers(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDChatBubble__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDChatBubble__uset_heading(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDChatBubble__init_2 :: proc(this: i64, p_background: i64, p_tag: i64) -> i64 {
    l_background: i64 = p_background;
    l_tag: i64 = p_tag;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDChatBubble__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDChatBubble__uset_background(this, (jx(GDRichText__s_rgb_1(l_background)) or_break jbody));
        jr_tpop(jfm);
        GDChatBubble__uset_tag(this, (GDChatBubble__uget_background(this) if jt((jx(jm_isEmpty_0(l_tag)) or_break jbody)) else (jx(GDRichText__s_rgb_1(l_tag)) or_break jbody)));
        jr_tpop(jfm);
    }
    return 0;
}
GDChatBubble__new_2 :: proc(p_background: i64, p_tag: i64) -> i64 {
    if GDChatBubble__sinit != 1 { GDChatBubble__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDChatBubble, jsize_GDChatBubble);
    GDChatBubble__init_2(this, p_background, p_tag);
    if jexc != 0 { return 0; }
    return this;
}
GDChatBubble__m_update_4 :: proc(this: i64, p_x: i64, p_y: i64, p_message: i64, p_title: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_message: i64 = p_message;
    l_title: i64 = p_title;
    jfm := jr_enter();
    jbody: {
        GDChatBubble__uset_x(this, l_x);
        jr_tpop(jfm);
        GDChatBubble__uset_y(this, l_y);
        jr_tpop(jfm);
        GDChatBubble__uset_title(this, l_title);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_equals_1(GDChatBubble__uget_message(this), l_message)) or_break jbody))), jfm) {
            GDChatBubble__uset_message(this, l_message);
            jr_tpop(jfm);
            GDChatBubble__uset_lines(this, (jx(jm_split_2(l_message, jr_str("\n"), (-1))) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDChatBubble__m_nameLayer_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb((jx(jr_alen(GDChatBubble__uget_nameLayers(this))) or_break jbody) == 0)) || jt(jb((jx(jr_aget(GDChatBubble__uget_nameLayers(this), 0)) or_break jbody) != l_layer)))), jfm) {
            GDChatBubble__uset_nameLayers(this, jr_arrayOfR([]i64{l_layer}));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDChatBubble__m_paint_2 :: proc(this: i64, p_graphics: i64, p_layer: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        jsetf_size(GDChatBubble__uget_style(this), (16 if jt(jb((jx(jr_alen(GDChatBubble__uget_lines(this))) or_break jbody) > 4)) else 20));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_color(GDChatBubble__uget_style(this), 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_w: i64 = jr_lmax(100, ji(jgetf_width(jgetf_gdObject(l_layer)) + 48));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_h: i64 = jr_lmax(60, ji(jgetf_height(jgetf_gdObject(l_layer)) + 36));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_px: i64 = ji(GDChatBubble__uget_x(this) - 32);
        jr_tpop(jfm);
        l_py: i64 = ji(ji(GDChatBubble__uget_y(this) - 24) - l_h);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_w != GDChatBubble__uget_width(this))) || jt(jb(l_h != GDChatBubble__uget_height(this))))), jfm) {
            GDChatBubble__uset_width(this, l_w);
            jr_tpop(jfm);
            GDChatBubble__uset_height(this, l_h);
            jr_tpop(jfm);
            GDChatBubble__uset_pixels(this, (jx(jr_newArray(ji(l_w * (ji(l_h + 24))))) or_break jbody));
            jr_tpop(jfm);
            if true {
                l_row: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_row < ji(l_h + 24))), jfm) { break; }
                l_radius: i64 = jr_lmax(0, ji(10 - jr_lmin(l_row, ji(ji(l_h - 1) - l_row))));
                jr_tpop(jfm);
                l_inset: i64 = (ji(10 - jr_d2i(Math__s_sqrt_1(jl2d(ji(100 - ji(l_radius * l_radius)))))) if jt(jb(l_row < l_h)) else 0);
                jr_tpop(jfm);
                l_start: i64 = (l_inset if jt(jb(l_row < l_h)) else 32);
                jr_tpop(jfm);
                l_end: i64 = (ji(l_w - l_inset) if jt(jb(l_row < l_h)) else ji(ji(ji(32 + l_h) + 24) - l_row));
                jr_tpop(jfm);
                if true {
                    l_col: i64 = l_start; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_col < l_end)), jfm) { break; }
                    jr_aset(GDChatBubble__uget_pixels(this), ji(ji(l_row * l_w) + l_col), (ji(0xff000000) | GDChatBubble__uget_background(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
        }
        jm_drawRGB_8(l_graphics, GDChatBubble__uget_pixels(this), 0, l_w, l_px, l_py, l_w, ji(l_h + 24), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDChatBubble__uget_title(this))) or_break jbody))), jfm) {
            l_labelWidth: i64 = ji(15 + ji(jm_length_0(GDChatBubble__uget_title(this)) * 10));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jr_alen(GDChatBubble__uget_heading(this))) or_break jbody) != ji(l_labelWidth * 24))), jfm) {
                GDChatBubble__uset_heading(this, (jx(jr_newArray(ji(l_labelWidth * 24))) or_break jbody));
                jr_tpop(jfm);
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_3 := true;
                    for {
                        if !jfirst_3 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_3 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDChatBubble__uget_heading(this))) or_break jbody))), jfm) { break; }
                    jr_aset(GDChatBubble__uget_heading(this), l_i, (ji(0xff000000) | GDChatBubble__uget_tag(this)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            }
            jm_drawRGB_8(l_graphics, GDChatBubble__uget_heading(this), 0, l_labelWidth, ji(l_px - 3), ji(l_py - 15), l_labelWidth, 24, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(jr_alen(GDChatBubble__uget_nameLayers(this))) or_break jbody) != 0)), jfm) {
                jsetf_size(GDChatBubble__uget_nameStyle(this), 15);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_color(GDChatBubble__uget_nameStyle(this), 0xffffff);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_paint_4(GDChatBubble__uget_nameStyle(this), l_graphics, (jx(jr_aget(GDChatBubble__uget_nameLayers(this), 0)) or_break jbody), ji(l_px + 4), ji(l_py - 12));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jnot((jx(jm_paint_4(GDChatBubble__uget_style(this), l_graphics, l_layer, ji(l_px + 24), ji(l_py + 18))) or_break jbody))), jfm) {
            jm_fallback_1(this, l_graphics);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDChatBubble__m_fallback_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
    jbody: {
        l_font: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_row: i64 = jm_getHeight_0(l_font);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_longest: i64 = jm_stringWidth_1(l_font, GDChatBubble__uget_title(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_4 := jr_own(GDChatBubble__uget_lines(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
            jindex_4: i64 = 0;
            for jindex_4 < jr_alen(jiterable_4) {
                l_line: i64 = jr_own(jr_aget(jiterable_4, jindex_4)); defer jr_ldrop(&l_line); jr_tpop(jfm);
                jindex_4 += 1;
            l_longest = jr_lmax(l_longest, jm_stringWidth_1(l_font, l_line));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_left: i64 = ji(GDChatBubble__uget_x(this) - 32);
        jr_tpop(jfm);
        l_top: i64 = ji(ji(GDChatBubble__uget_y(this) - 24) - GDChatBubble__uget_height(this));
        jr_tpop(jfm);
        l_previous: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setColor_1(l_graphics, GDChatBubble__uget_background(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_fillRoundRect_6(l_graphics, l_left, l_top, ji(l_longest + 48), ji(ji(l_row * (jx(jr_alen(GDChatBubble__uget_lines(this))) or_break jbody)) + 36), 20, 20);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_index < 25)), jfm) { break; }
            jm_drawLine_4(l_graphics, GDChatBubble__uget_x(this), ji(GDChatBubble__uget_y(this) - l_index), ji(GDChatBubble__uget_x(this) + l_index), ji(GDChatBubble__uget_y(this) - l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_setColor_1(l_graphics, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_6 := true;
            for {
                if !jfirst_6 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_6 = false;
                if !jr_tv(jt(jb(l_index < (jx(jr_alen(GDChatBubble__uget_lines(this))) or_break jbody))), jfm) { break; }
            jm_drawString_4(l_graphics, (jx(jr_aget(GDChatBubble__uget_lines(this), l_index)) or_break jbody), ji(l_left + 24), ji(ji(l_top + 18) + ji(l_index * l_row)), (Graphics__sget_LEFT() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDChatBubble__uget_title(this))) or_break jbody))), jfm) {
            jm_setColor_1(l_graphics, GDChatBubble__uget_tag(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_fillRoundRect_6(l_graphics, ji(l_left - 3), ji(l_top - jidiv(l_row, 2)), ji((jx(jm_stringWidth_1(l_font, GDChatBubble__uget_title(this))) or_break jbody) + 16), ji(l_row + 6), 10, 10);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, 0xffffff);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_drawString_4(l_graphics, GDChatBubble__uget_title(this), ji(l_left + 4), ji(ji(l_top - jidiv(l_row, 2)) + 3), (Graphics__sget_LEFT() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_setColor_1(l_graphics, l_previous);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

