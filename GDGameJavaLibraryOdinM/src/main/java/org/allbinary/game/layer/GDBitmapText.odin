// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.HashMap
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDBitmapText extends Object
// jfield GDBitmapText glyphs lineHeight wrap atlasWidth scale atlas pixels mask width height tint text recolor outlined buttonThickness buttonColor buttonPixels
// jref GDBitmapText glyphs atlas pixels mask text outlined buttonPixels
// jprivate GDBitmapText wordWidth_1
// jprivate GDBitmapText drawGlyph_3
// jprivate GDBitmapText outline_3
GDBitmapText__sinit: i64 = 0;
GDBitmapText__sv_EMPTY: i64 = 0;
GDBitmapText__sget_EMPTY :: proc() -> i64 { if GDBitmapText__sinit != 1 { GDBitmapText__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDBitmapText__sv_EMPTY); }
GDBitmapText__sset_EMPTY :: proc(v: i64) -> i64 { if GDBitmapText__sinit != 1 { GDBitmapText__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDBitmapText__sv_EMPTY, v); return v; }
GDBitmapText__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDBitmapText__sv_EMPTY, GDBitmapText__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDBitmapText__clinit :: proc() -> i64 {
    if GDBitmapText__sinit != 0 { return jr_classInitAgain(GDBitmapText__sinit, "org.allbinary.game.layer.GDBitmapText"); }
    GDBitmapText__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDBitmapText__sinit = 2; return 0; }
    GDBitmapText__sbody();
    if jexc != 0 { GDBitmapText__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDBitmapText__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDBitmapText__uset_glyphs(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDBitmapText__uset_atlas(this, jr_newArray(0));
    jr_tpop(jfm);
    GDBitmapText__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDBitmapText__uset_mask(this, jr_newArray(0));
    jr_tpop(jfm);
    GDBitmapText__uset_text(this, jr_str(""));
    jr_tpop(jfm);
    GDBitmapText__uset_recolor(this, 1);
    jr_tpop(jfm);
    GDBitmapText__uset_outlined(this, jr_str(""));
    jr_tpop(jfm);
    GDBitmapText__uset_buttonPixels(this, jr_newArray(0));
    jr_tpop(jfm);
    return 0;
}
GDBitmapText__m_buttonOutline_2 :: proc(this: i64, p_thickness: i64, p_color: i64) -> i64 {
    l_thickness: i64 = p_thickness;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(this == GDBitmapText__sget_EMPTY())), jfm) {
            { return 0; }
        }
        l_edge: i64 = (GDRichText__s_rgb_1(l_color) if jt(jb(jt(jb(l_thickness > 0)) && jt(jnot((jx(jm_isEmpty_0(l_color)) or_break jbody))))) else 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(GDBitmapText__uget_buttonThickness(this) == l_thickness)) && jt(jb(GDBitmapText__uget_buttonColor(this) == l_edge)))), jfm) {
            { return 0; }
        }
        GDBitmapText__uset_buttonThickness(this, l_thickness);
        jr_tpop(jfm);
        GDBitmapText__uset_buttonColor(this, l_edge);
        jr_tpop(jfm);
        GDBitmapText__uset_recolor(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDBitmapText__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDBitmapText__initFields(this);
    if jexc != 0 { return 0; }
    return 0;
}
GDBitmapText__new_0 :: proc() -> i64 {
    if GDBitmapText__sinit != 1 { GDBitmapText__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDBitmapText, jsize_GDBitmapText);
    GDBitmapText__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDBitmapText__init_6 :: proc(this: i64, p_asset: i64, p_metrics: i64, p_scale: i64, p_wrap: i64, p_tint: i64, p_initial: i64) -> i64 {
    l_asset: i64 = p_asset;
    l_metrics: i64 = p_metrics;
    l_scale: i64 = p_scale;
    l_wrap: i64 = p_wrap;
    l_tint: i64 = p_tint;
    l_initial: i64 = p_initial;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDBitmapText__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        l_image: i64 = jr_own(GDWorldImage__s_load_1(l_asset)); defer jr_ldrop(&l_image);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDBitmapText__uset_atlasWidth(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDBitmapText__uset_atlas(this, (jx(jr_newArray(ji(GDBitmapText__uget_atlasWidth(this) * jm_getHeight_0(l_image)))) or_break jbody));
        jr_tpop(jfm);
        jm_getRGB_7(l_image, GDBitmapText__uget_atlas(this), 0, GDBitmapText__uget_atlasWidth(this), 0, 0, GDBitmapText__uget_atlasWidth(this), (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDBitmapText__uset_scale(this, l_scale);
        jr_tpop(jfm);
        GDBitmapText__uset_wrap(this, l_wrap);
        jr_tpop(jfm);
        GDBitmapText__uset_tint(this, l_tint);
        jr_tpop(jfm);
        l_fields: i64 = jr_own(jm_split_1(l_metrics, jr_str(","))); defer jr_ldrop(&l_fields);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDBitmapText__uset_lineHeight(this, (jx(Integer__s_parseInt_1((jx(jr_aget(l_fields, 0)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 1; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 8); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(ji(l_i + 7) < (jx(jr_alen(l_fields)) or_break jbody))), jfm) { break; }
            l_glyph: i64 = jr_own(jr_newArray(7)); defer jr_ldrop(&l_glyph);
            jr_tpop(jfm);
            if true {
                l_k: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_k = ji(l_k + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_k < 7)), jfm) { break; }
                jr_aset(l_glyph, l_k, (jx(Integer__s_parseInt_1((jx(jr_aget(l_fields, ji(ji(l_i + l_k) + 1))) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            jm_put_2(GDBitmapText__uget_glyphs(this), (jx(Integer__s_valueOf_1(Integer__s_parseInt_1((jx(jr_aget(l_fields, l_i)) or_break jbody)))) or_break jbody), l_glyph);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        l_value: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(l_initial)) or_break jbody))), jfm) {
            if true {
                jiterable_3 := jr_own((jx(jm_split_1(l_initial, jr_str(","))) or_break jbody)); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
                jindex_3: i64 = 0;
                for jindex_3 < jr_alen(jiterable_3) {
                    l_code: i64 = jr_own(jr_aget(jiterable_3, jindex_3)); defer jr_ldrop(&l_code); jr_tpop(jfm);
                    jindex_3 += 1;
                jm_append_1(l_value, jr_strOfChar(jr_c16((jx(Integer__s_parseInt_1(l_code)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        }
        jm_setText_1(this, (jx(jm_toString_0(l_value)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDBitmapText__new_6 :: proc(p_asset: i64, p_metrics: i64, p_scale: i64, p_wrap: i64, p_tint: i64, p_initial: i64) -> i64 {
    if GDBitmapText__sinit != 1 { GDBitmapText__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDBitmapText, jsize_GDBitmapText);
    GDBitmapText__init_6(this, p_asset, p_metrics, p_scale, p_wrap, p_tint, p_initial);
    if jexc != 0 { return 0; }
    return this;
}
GDBitmapText__m_text_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDBitmapText__uget_text(this), jfm); }
    return 0;
}
GDBitmapText__m_tint_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDBitmapText__uget_tint(this), jfm); }
    return 0;
}
GDBitmapText__m_width_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDBitmapText__uget_width(this), jfm); }
    return 0;
}
GDBitmapText__m_height_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDBitmapText__uget_height(this), jfm); }
    return 0;
}
GDBitmapText__m_setTint_1 :: proc(this: i64, p_color: i64) -> i64 {
    l_color: i64 = p_color;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(this != GDBitmapText__sget_EMPTY())) && jt(jb(GDBitmapText__uget_tint(this) != l_color)))), jfm) {
            GDBitmapText__uset_tint(this, l_color);
            jr_tpop(jfm);
            GDBitmapText__uset_recolor(this, 1);
            jr_tpop(jfm);
        }
    return 0;
}
GDBitmapText__m_wordWidth_1 :: proc(this: i64, p_start: i64) -> i64 {
    l_start: i64 = p_start;
    jfm := jr_enter();
    jbody: {
        l_length: i64 = 0;
        if true {
            l_i: i64 = l_start; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(jt(jb(l_i < (jx(jm_length_0(GDBitmapText__uget_text(this))) or_break jbody))) && jt(jnot((jx(Character__s_isWhitespace_1((jx(jm_charAt_1(GDBitmapText__uget_text(this), l_i)) or_break jbody))) or_break jbody))))), jfm) { break; }
            l_glyph: i64 = jr_own(jm_get_1(GDBitmapText__uget_glyphs(this), Integer__s_valueOf_1((jx(jm_charAt_1(GDBitmapText__uget_text(this), l_i)) or_break jbody)))); defer jr_ldrop(&l_glyph);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_glyph != 0)), jfm) {
                l_length = ji(l_length + jr_aget(l_glyph, 6));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        { return jr_tv(l_length, jfm); }
    }
    return 0;
}
GDBitmapText__m_colorGlyphs_2 :: proc(this: i64, p_symbols: i64, p_rgb: i64) -> i64 {
    l_symbols: i64 = p_symbols;
    l_rgb: i64 = p_rgb;
    jfm := jr_enter();
    jbody: {
        GDBitmapText__uset_outlined(this, (l_symbols if jt(jb(((l_rgb & 0xffffff)) == 0xffffff)) else jr_str("")));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_symbols)) or_break jbody))), jfm) { break; }
            l_glyph: i64 = jr_own(jm_get_1(GDBitmapText__uget_glyphs(this), Integer__s_valueOf_1((jx(jm_charAt_1(l_symbols, l_i)) or_break jbody)))); defer jr_ldrop(&l_glyph);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_glyph == 0)), jfm) {
                { continue; }
            }
            if true {
                l_y: i64 = 0; jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_y = ji(l_y + 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_y < (jx(jr_aget(l_glyph, 3)) or_break jbody))), jfm) { break; }
                l_start: i64 = ji(ji((ji(jr_aget(l_glyph, 1) + l_y)) * GDBitmapText__uget_atlasWidth(this)) + jr_aget(l_glyph, 0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_x: i64 = 0; jr_tpop(jfm);
                    jfirst_7 := true;
                    for {
                        if !jfirst_7 {
                            l_x = ji(l_x + 1); jr_tpop(jfm);
                        }
                        jfirst_7 = false;
                        if !jr_tv(jt(jb(l_x < (jx(jr_aget(l_glyph, 2)) or_break jbody))), jfm) { break; }
                    jr_aset(GDBitmapText__uget_atlas(this), ji(l_start + l_x), ((((jx(jr_aget(GDBitmapText__uget_atlas(this), ji(l_start + l_x))) or_break jbody) & ji(0xff000000))) | ((l_rgb & 0xffffff))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            }
        }
    }
    return 0;
}
GDBitmapText__m_setText_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(this == GDBitmapText__sget_EMPTY())) || jt((jx(jm_equals_1(GDBitmapText__uget_text(this), l_value)) or_break jbody)))), jfm) {
            { return 0; }
        }
        GDBitmapText__uset_text(this, l_value);
        jr_tpop(jfm);
        l_maxWidth: i64 = 0;
        if true {
            l_pass: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_pass = ji(l_pass + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_pass < 2)), jfm) { break; }
            l_x: i64 = 0;
            l_y: i64 = 0;
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_9 := true;
                for {
                    if !jfirst_9 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_9 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_value)) or_break jbody))), jfm) { break; }
                l_letter: i64 = jm_charAt_1(l_value, l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_letter == 10)), jfm) {
                    l_x = 0;
                    jr_tpop(jfm);
                    l_y = ji(l_y + GDBitmapText__uget_lineHeight(this));
                    jr_tpop(jfm);
                    { continue; }
                }
                l_glyph: i64 = jr_own(jm_get_1(GDBitmapText__uget_glyphs(this), Integer__s_valueOf_1(l_letter))); defer jr_ldrop(&l_glyph);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_glyph == 0)), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(GDBitmapText__uget_wrap(this) > 0)) && jt(jb(l_x > 0)))) && jt(jb(l_i > 0)))) && jt((jx(Character__s_isWhitespace_1((jx(jm_charAt_1(l_value, ji(l_i - 1))) or_break jbody))) or_break jbody)))) && jt(jb(jf(jd(jf(jl2d((ji(l_x + (jx(jm_wordWidth_1(this, l_i)) or_break jbody))))) * jf(GDBitmapText__uget_scale(this)))) > jf(jl2d(GDBitmapText__uget_wrap(this))))))), jfm) {
                    l_x = 0;
                    jr_tpop(jfm);
                    l_y = ji(l_y + GDBitmapText__uget_lineHeight(this));
                    jr_tpop(jfm);
                }
                if jr_tv(jt(jb(l_pass == 1)), jfm) {
                    if jr_tv(jt(jb((jx(String__m_indexOfChar_1(GDBitmapText__uget_outlined(this), l_letter)) or_break jbody) >= 0)), jfm) {
                        jm_outline_3(this, l_glyph, ji(l_x + jr_aget(l_glyph, 4)), ji(l_y + (jx(jr_aget(l_glyph, 5)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_drawGlyph_3(this, l_glyph, ji(l_x + jr_aget(l_glyph, 4)), ji(l_y + (jx(jr_aget(l_glyph, 5)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_maxWidth = jr_lmax(l_maxWidth, ji(ji(l_x + jr_aget(l_glyph, 4)) + jr_aget(l_glyph, 2)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_x = ji(l_x + jr_aget(l_glyph, 6));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jr_tv(jt(jb(l_pass == 0)), jfm) {
                GDBitmapText__uset_width(this, jr_lmax(1, jr_d2i(Math__s_ceil_1(jd(jf(jl2d(l_maxWidth)) * jf(GDBitmapText__uget_scale(this)))))));
                jr_tpop(jfm);
                GDBitmapText__uset_height(this, jr_lmax(1, jr_d2i(Math__s_ceil_1(jd(jf(jl2d((ji(l_y + GDBitmapText__uget_lineHeight(this))))) * jf(GDBitmapText__uget_scale(this)))))));
                jr_tpop(jfm);
                GDBitmapText__uset_mask(this, (jx(jr_newArray(ji(GDBitmapText__uget_width(this) * GDBitmapText__uget_height(this)))) or_break jbody));
                jr_tpop(jfm);
                GDBitmapText__uset_pixels(this, (jx(jr_newArray(jr_alen(GDBitmapText__uget_mask(this)))) or_break jbody));
                jr_tpop(jfm);
            }
            }
        }
        GDBitmapText__uset_recolor(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDBitmapText__m_drawGlyph_3 :: proc(this: i64, p_glyph: i64, p_dx: i64, p_dy: i64) -> i64 {
    l_glyph: i64 = p_glyph;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    jfm := jr_enter();
    jbody: {
        l_left: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_dx)) * jf(GDBitmapText__uget_scale(this)))));
        jr_tpop(jfm);
        l_top: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_dy)) * jf(GDBitmapText__uget_scale(this)))));
        jr_tpop(jfm);
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_10 := true;
            for {
                if !jfirst_10 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_10 = false;
                if !jr_tv(jt(jb(jt(jb(jf(jl2d(l_y)) < jf(jd(jf((jx(jl2d(jr_aget(l_glyph, 3))) or_break jbody)) * jf(GDBitmapText__uget_scale(this)))))) && jt(jb(ji(l_top + l_y) < GDBitmapText__uget_height(this))))), jfm) { break; }
            if jr_tv(jt(jb(ji(l_top + l_y) < 0)), jfm) {
                { continue; }
            }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_11 := true;
                for {
                    if !jfirst_11 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_11 = false;
                    if !jr_tv(jt(jb(jt(jb(jf(jl2d(l_x)) < jf(jd(jf((jx(jl2d(jr_aget(l_glyph, 2))) or_break jbody)) * jf(GDBitmapText__uget_scale(this)))))) && jt(jb(ji(l_left + l_x) < GDBitmapText__uget_width(this))))), jfm) { break; }
                if jr_tv(jt(jb(ji(l_left + l_x) < 0)), jfm) {
                    { continue; }
                }
                l_pixel: i64 = jr_aget(GDBitmapText__uget_atlas(this), ji(ji(ji((ji(jr_aget(l_glyph, 1) + jr_d2i((jd(jf(jl2d(l_y)) / jf(GDBitmapText__uget_scale(this))))))) * GDBitmapText__uget_atlasWidth(this)) + jr_aget(l_glyph, 0)) + jr_d2i((jd(jf(jl2d(l_x)) / jf(GDBitmapText__uget_scale(this)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jiushr(l_pixel, 24)) != 0)), jfm) {
                    jr_aset(GDBitmapText__uget_mask(this), ji(ji(ji((ji(l_top + l_y)) * GDBitmapText__uget_width(this)) + l_left) + l_x), l_pixel);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            }
        }
    }
    return 0;
}
GDBitmapText__m_outline_3 :: proc(this: i64, p_glyph: i64, p_dx: i64, p_dy: i64) -> i64 {
    l_glyph: i64 = p_glyph;
    l_dx: i64 = p_dx;
    l_dy: i64 = p_dy;
    jfm := jr_enter();
    jbody: {
        l_left: i64 = jr_d2i((jd(jf(jl2d(l_dx)) * jf(GDBitmapText__uget_scale(this)))));
        jr_tpop(jfm);
        l_top: i64 = jr_d2i((jd(jf(jl2d(l_dy)) * jf(GDBitmapText__uget_scale(this)))));
        jr_tpop(jfm);
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_12 := true;
            for {
                if !jfirst_12 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_12 = false;
                if !jr_tv(jt(jb(jf(jl2d(l_y)) < jf(jd(jf((jx(jl2d(jr_aget(l_glyph, 3))) or_break jbody)) * jf(GDBitmapText__uget_scale(this)))))), jfm) { break; }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_13 := true;
                for {
                    if !jfirst_13 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_13 = false;
                    if !jr_tv(jt(jb(jf(jl2d(l_x)) < jf(jd(jf((jx(jl2d(jr_aget(l_glyph, 2))) or_break jbody)) * jf(GDBitmapText__uget_scale(this)))))), jfm) { break; }
                l_pixel: i64 = jr_aget(GDBitmapText__uget_atlas(this), ji(ji(ji((ji(jr_aget(l_glyph, 1) + jr_d2i((jd(jf(jl2d(l_y)) / jf(GDBitmapText__uget_scale(this))))))) * GDBitmapText__uget_atlasWidth(this)) + jr_aget(l_glyph, 0)) + jr_d2i((jd(jf(jl2d(l_x)) / jf(GDBitmapText__uget_scale(this)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jiushr(l_pixel, 24)) < 128)), jfm) {
                    { continue; }
                }
                if true {
                    l_row: i64 = jr_lmax(0, ji(ji(l_top + l_y) - 1)); jr_tpop(jfm);
                    jfirst_14 := true;
                    for {
                        if !jfirst_14 {
                            l_row = ji(l_row + 1); jr_tpop(jfm);
                        }
                        jfirst_14 = false;
                        if !jr_tv(jt(jb(l_row <= jr_lmin(ji(GDBitmapText__uget_height(this) - 1), ji(ji(l_top + l_y) + 1)))), jfm) { break; }
                    if true {
                        l_col: i64 = jr_lmax(0, ji(ji(l_left + l_x) - 1)); jr_tpop(jfm);
                        jfirst_15 := true;
                        for {
                            if !jfirst_15 {
                                l_col = ji(l_col + 1); jr_tpop(jfm);
                            }
                            jfirst_15 = false;
                            if !jr_tv(jt(jb(l_col <= jr_lmin(ji(GDBitmapText__uget_width(this) - 1), ji(ji(l_left + l_x) + 1)))), jfm) { break; }
                        l_index: i64 = ji(ji(l_row * GDBitmapText__uget_width(this)) + l_col);
                        jr_tpop(jfm);
                        if jr_tv(jt(jb((jx(jr_aget(GDBitmapText__uget_mask(this), l_index)) or_break jbody) == 0)), jfm) {
                            jr_aset(GDBitmapText__uget_mask(this), l_index, ji(0xff202020));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        }
                    }
                    }
                }
                }
            }
            }
        }
    }
    return 0;
}
GDBitmapText__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDBitmapText__uget_pixels(this))) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDBitmapText__uget_recolor(this)), jfm) {
            if jr_tv(jt(jb(jt(jb(GDBitmapText__uget_buttonThickness(this) > 0)) && jt(jb(jr_alen(GDBitmapText__uget_buttonPixels(this)) != (jx(jr_alen(GDBitmapText__uget_mask(this))) or_break jbody))))), jfm) {
                GDBitmapText__uset_buttonPixels(this, (jx(jr_newArray(jr_alen(GDBitmapText__uget_mask(this)))) or_break jbody));
                jr_tpop(jfm);
            }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_16 := true;
                for {
                    if !jfirst_16 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_16 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(GDBitmapText__uget_mask(this))) or_break jbody))), jfm) { break; }
                l_pixel: i64 = jr_aget(GDBitmapText__uget_mask(this), l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(GDBitmapText__uget_buttonThickness(this) > 0)), jfm) {
                    jr_aset(GDBitmapText__uget_buttonPixels(this), l_i, (((l_pixel & ji(0xff000000))) | ((GDBitmapText__uget_buttonColor(this) & 0xffffff))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_red: i64 = jidiv(ji((((jiushr(l_pixel, 16)) & 255)) * (((jiushr(GDBitmapText__uget_tint(this), 16)) & 255))), 255);
                jr_tpop(jfm);
                l_green: i64 = jidiv(ji((((jiushr(l_pixel, 8)) & 255)) * (((jiushr(GDBitmapText__uget_tint(this), 8)) & 255))), 255);
                jr_tpop(jfm);
                l_blue: i64 = jidiv(ji(((l_pixel & 255)) * ((GDBitmapText__uget_tint(this) & 255))), 255);
                jr_tpop(jfm);
                jr_aset(GDBitmapText__uget_pixels(this), l_i, (((((l_pixel & ji(0xff000000))) | (jishl(l_red, 16))) | (jishl(l_green, 8))) | l_blue));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            GDBitmapText__uset_recolor(this, 0);
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(GDBitmapText__uget_buttonThickness(this) > 0)), jfm) {
            if true {
                l_step: i64 = 0; jr_tpop(jfm);
                jfirst_17 := true;
                for {
                    if !jfirst_17 {
                        l_step = ji(l_step + 1); jr_tpop(jfm);
                    }
                    jfirst_17 = false;
                    if !jr_tv(jt(jb(l_step < 16)), jfm) { break; }
                l_dx: i64 = ji(Math__s_round_1(jd(jf(jl2d(GDBitmapText__uget_buttonThickness(this))) * jf(Math__s_cos_1(jd(jf(jd(jf(jl2d(l_step)) * jf(Math__sget_PI()))) / jf(jd(8.0))))))));
                jr_tpop(jfm);
                l_dy: i64 = ji(Math__s_round_1(jd(jf(jl2d(GDBitmapText__uget_buttonThickness(this))) * jf(Math__s_sin_1(jd(jf(jd(jf(jl2d(l_step)) * jf(Math__sget_PI()))) / jf(jd(8.0))))))));
                jr_tpop(jfm);
                jm_drawRGB_8(l_graphics, GDBitmapText__uget_buttonPixels(this), 0, GDBitmapText__uget_width(this), ji(l_x + l_dx), ji(l_y + l_dy), GDBitmapText__uget_width(this), GDBitmapText__uget_height(this), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        jm_drawRGB_8(l_graphics, GDBitmapText__uget_pixels(this), 0, GDBitmapText__uget_width(this), l_x, l_y, GDBitmapText__uget_width(this), GDBitmapText__uget_height(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

