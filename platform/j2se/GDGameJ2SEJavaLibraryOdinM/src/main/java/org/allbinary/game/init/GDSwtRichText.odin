// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.init
// jimport java.awt.BasicStroke
// jimport java.awt.Color
// jimport java.awt.Font
// jimport java.awt.Graphics2D
// jimport java.awt.RenderingHints
// jimport java.awt.Shape
// jimport java.awt.font.FontRenderContext
// jimport java.awt.font.LineBreakMeasurer
// jimport java.awt.font.TextAttribute
// jimport java.awt.font.TextLayout
// jimport java.awt.geom.AffineTransform
// jimport java.awt.image.BufferedImage
// jimport java.awt.image.DataBufferInt
// jimport java.text.AttributedString
// jimport java.util.ArrayList
// jimport java.util.Locale
// jimport java.util.Objects
// jimport java.util.WeakHashMap
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRichText

// jclass GDSwtRichText extends Renderer
// jfield GDSwtRichText cache
// jref GDSwtRichText cache
GDSwtRichText__sinit: i64 = 0;
GDSwtRichText__sv_CONTEXT: i64 = 0;
GDSwtRichText__sget_CONTEXT :: proc() -> i64 { if GDSwtRichText__sinit != 1 { GDSwtRichText__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDSwtRichText__sv_CONTEXT); }
GDSwtRichText__sset_CONTEXT :: proc(v: i64) -> i64 { if GDSwtRichText__sinit != 1 { GDSwtRichText__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDSwtRichText__sv_CONTEXT, v); return v; }
GDSwtRichText__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jbody: {
    jr_sset(&GDSwtRichText__sv_CONTEXT, FontRenderContext__new_3((jx(AffineTransform__new_0()) or_break jbody), 1, 1));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
GDSwtRichText__clinit :: proc() -> i64 {
    if GDSwtRichText__sinit != 0 { return jr_classInitAgain(GDSwtRichText__sinit, "org.allbinary.game.init.GDSwtRichText"); }
    GDSwtRichText__sinit = 1;
    Renderer__clinit();
    if jexc != 0 { GDSwtRichText__sinit = 2; return 0; }
    GDSwtRichText__sbody();
    if jexc != 0 { GDSwtRichText__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDSwtRichText__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDSwtRichText__uset_cache(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDSwtRichText__init_0 :: proc(this: i64) -> i64 {
    Renderer__init_0(this);
    if jexc != 0 { return 0; }
    return GDSwtRichText__initFields(this);
}
GDSwtRichText__new_0 :: proc() -> i64 {
    if GDSwtRichText__sinit != 1 { GDSwtRichText__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDSwtRichText, jsize_GDSwtRichText);
    GDSwtRichText__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSwtRichText__s_parse_3 :: proc(p_source: i64, p_base: i64, p_spans: i64) -> i64 {
    if GDSwtRichText__sinit != 1 { GDSwtRichText__clinit(); if jexc != 0 { return 0; } }
    l_source: i64 = p_source;
    l_base: i64 = p_base;
    l_spans: i64 = p_spans;
    jfm := jr_enter();
    jbody: {
        l_stack: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_stack);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_plain: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_plain);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_current: i64 = jr_own(Span__new_1(l_base)); defer jr_ldrop(&l_current);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_5 := true;
            for {
                if !jfirst_5 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_5 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_source)) or_break jbody))), jfm) { break; }
            l_ch: i64 = jm_charAt_1(l_source, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt((jx(jgetf_markup(l_base)) or_break jbody)) && jt(jb(l_ch == 91)))), jfm) {
                l_end: i64 = String__m_indexOfChar_2(l_source, 93, ji(l_i + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_end > l_i)), jfm) {
                    l_tag: i64 = jr_own(jm_substring_2(l_source, ji(l_i + 1), l_end)); defer jr_ldrop(&l_tag);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_close: i64 = jb(jt((jx(jm_startsWith_1(l_tag, jr_str("/"))) or_break jbody)) && jt(jnot(jm_isEmpty_0(l_stack))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_next: i64 = jr_own((Span__new_b_1((jx(jm_get_1(l_stack, ji((jx(jm_size_0(l_stack)) or_break jbody) - 1))) or_break jbody)) if jt(l_close) else Span__new_b_1(l_current))); defer jr_ldrop(&l_next);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(l_close) || jt((jx(jm_apply_1(l_next, l_tag)) or_break jbody)))), jfm) {
                        jsetf_end(l_current, (jx(jm_length_0(l_plain)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jgetf_end(l_current) > (jx(jgetf_begin(l_current)) or_break jbody))), jfm) {
                            jm_add_1(l_spans, l_current);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        if jr_tv(jt(l_close), jfm) {
                            jm_removeAt_1(l_stack, ji((jx(jm_size_0(l_stack)) or_break jbody) - 1));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        } else {
                            jm_add_1(l_stack, l_current);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        jr_lset(&l_current, l_next);
                        jr_tpop(jfm);
                        jsetf_begin(l_current, (jx(jm_length_0(l_plain)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_i = l_end;
                        jr_tpop(jfm);
                        { continue; }
                    }
                }
            }
            if jr_tv(jt(jb(l_ch != 13)), jfm) {
                jm_append_1(l_plain, jr_strOfChar(l_ch));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        jsetf_end(l_current, (jx(jm_length_0(l_plain)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jgetf_end(l_current) > (jx(jgetf_begin(l_current)) or_break jbody))), jfm) {
            jm_add_1(l_spans, l_current);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_toString_0(l_plain), jfm); }
    }
    return 0;
}
GDSwtRichText__m_paint_5 :: proc(this: i64, p_style: i64, p_graphics: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_style: i64 = p_style;
    l_graphics: i64 = p_graphics;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_content: i64 = jr_own(jm_Text_0(l_layer)); defer jr_ldrop(&l_content);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_signature: i64 = Objects__s_hash_11(jgetf_family(l_style), jgetf_align(l_style), Integer__s_valueOf_1(jgetf_size(l_style)), Integer__s_valueOf_1(jgetf_color(l_style)), Integer__s_valueOf_1(jgetf_wrap(l_style)), Boolean__s_valueOf_1(jgetf_shadow(l_style)), Integer__s_valueOf_1(jgetf_shadowColor(l_style)), Integer__s_valueOf_1(jgetf_outline(l_style)), Integer__s_valueOf_1(jgetf_outlineWidth(l_style)), Integer__s_valueOf_1(jgetf_distance(l_style)), (jx(Double__s_valueOf_1(jgetf_direction(l_style))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_frame: i64 = jr_own(jm_get_1(GDSwtRichText__uget_cache(this), l_style)); defer jr_ldrop(&l_frame);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_frame == 0)) || jt(jb((jx(jgetf_signature(l_frame)) or_break jbody) != l_signature)))) || jt(jnot((jx(jm_equals_1((jx(jgetf_source(l_frame)) or_break jbody), l_content)) or_break jbody))))), jfm) {
            jr_lset(&l_frame, Frame__new_3(l_style, l_content, l_signature));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_put_2(GDSwtRichText__uget_cache(this), l_style, l_frame);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setTextGeometry_2(l_layer, jgetf_width(l_frame), (jx(jgetf_height(l_frame)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_alpha: i64 = jr_lmin(255, jr_lmax(0, jr_d2i(jgetf_opacity(jgetf_gdObject(l_layer)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_alpha > 0)), jfm) {
            l_pixels: i64 = 0; defer jr_ldrop(&l_pixels);
            if jr_tv(jt(jb(l_alpha == 255)), jfm) {
                jr_lset(&l_pixels, jgetf_pixels(l_frame));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jr_lset(&l_pixels, jr_newArray(jr_alen(jgetf_pixels(l_frame))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_12 := true;
                    for {
                        if !jfirst_12 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_12 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_pixels)) or_break jbody))), jfm) { break; }
                    l_rgba: i64 = jr_aget(jgetf_pixels(l_frame), l_i);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(l_pixels, l_i, ((jishl((jidiv((ji((jiushr(l_rgba, 24)) * l_alpha)), 255)), 24)) | ((l_rgba & 0xffffff))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            }
            jm_drawRGB_8(l_graphics, l_pixels, 0, jgetf_width(l_frame), l_x, l_y, jgetf_width(l_frame), (jx(jgetf_height(l_frame)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return 1; }
    }
    return 0;
}

// jclass Span extends Object
// jfield Span begin end style size color outline shadow spacing family
// jref Span family
// jouter Span GDSwtRichText
Span__sinit: i64 = 0;
Span__clinit :: proc() -> i64 {
    if Span__sinit != 0 { return jr_classInitAgain(Span__sinit, "org.allbinary.game.init.GDSwtRichText$Span"); }
    Span__sinit = 1;
    Object__clinit();
    if jexc != 0 { Span__sinit = 2; }
    return 0;
}
Span__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Span__init_1 :: proc(this: i64, p_base: i64) -> i64 {
    l_base: i64 = p_base;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Span__initFields(this);
    jfm := jr_enter();
    jbody: {
            Span__uset_size(this, (jx(jgetf_size(l_base)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_color(this, (jx(jgetf_color(l_base)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_outline(this, ((jx(jgetf_outline(l_base)) or_break jbody) if jt(jb((jx(jgetf_outlineWidth(l_base)) or_break jbody) > 0)) else (-1)));
            jr_tpop(jfm);
            Span__uset_shadow(this, ((jx(jgetf_shadowColor(l_base)) or_break jbody) if jt((jx(jgetf_shadow(l_base)) or_break jbody)) else (-1)));
            jr_tpop(jfm);
            Span__uset_family(this, (jx(jgetf_family(l_base)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Span__new_1 :: proc(p_base: i64) -> i64 {
    if Span__sinit != 1 { Span__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Span, jsize_Span);
    Span__init_1(this, p_base);
    if jexc != 0 { return 0; }
    return this;
}
Span__init_b_1 :: proc(this: i64, p_source: i64) -> i64 {
    l_source: i64 = p_source;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Span__initFields(this);
    jfm := jr_enter();
    jbody: {
            Span__uset_style(this, (jx(jgetf_style(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_size(this, (jx(jgetf_size(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_family(this, (jx(jgetf_family(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_color(this, (jx(jgetf_color(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_spacing(this, (jx(jgetf_spacing(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_outline(this, (jx(jgetf_outline(l_source)) or_break jbody));
            jr_tpop(jfm);
            Span__uset_shadow(this, (jx(jgetf_shadow(l_source)) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Span__new_b_1 :: proc(p_source: i64) -> i64 {
    if Span__sinit != 1 { Span__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Span, jsize_Span);
    Span__init_b_1(this, p_source);
    if jexc != 0 { return 0; }
    return this;
}
Span__s_color_1 :: proc(p_value: i64) -> i64 {
    if Span__sinit != 1 { Span__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
            jsw_1: {
                jswitch_1 := jr_own((jx(jm_toLowerCase_1(l_value, Locale__sget_ROOT())) or_break jbody)); defer jr_ldrop(&jswitch_1); jr_tpop(jfm);
                if jr_seq(jswitch_1, jr_str("red")) {
                    { return 0xff0000; }
                } else if jr_seq(jswitch_1, jr_str("blue")) {
                    { return 0x0000ff; }
                } else if jr_seq(jswitch_1, jr_str("green")) {
                    { return 0x008000; }
                } else if jr_seq(jswitch_1, jr_str("yellow")) {
                    { return 0xffff00; }
                } else if jr_seq(jswitch_1, jr_str("white")) {
                    { return 0xffffff; }
                } else if jr_seq(jswitch_1, jr_str("black")) {
                    { return 0; }
                } else {
                    { return jr_tv(GDRichText__s_rgb_1(l_value), jfm); }
                }
            }
    }
    return 0;
}
Span__m_apply_1 :: proc(this: i64, p_tag: i64) -> i64 {
    l_tag: i64 = p_tag;
    jfm := jr_enter();
            l_equal: i64 = String__m_indexOfChar_1(l_tag, 61);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_token: i64 = jr_own((l_tag if jt(jb(l_equal < 0)) else jm_substring_2(l_tag, 0, l_equal))); defer jr_ldrop(&l_token);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_value: i64 = jr_own(jm_substring_1(l_tag, ji(l_equal + 1))); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jtry_2: {
                jsw_4: {
                    jswitch_4 := jr_own(l_token); defer jr_ldrop(&jswitch_4); jr_tpop(jfm);
                    if jr_seq(jswitch_4, jr_str("b")) {
                        Span__uset_style(this, (Span__uget_style(this) | Font__sget_BOLD()));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("i")) {
                        Span__uset_style(this, (Span__uget_style(this) | Font__sget_ITALIC()));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("color")) {
                        Span__uset_color(this, (jx(Span__s_color_1(l_value)) or_break jtry_2));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("outline")) {
                        Span__uset_outline(this, (jx(Span__s_color_1(l_value)) or_break jtry_2));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("shadow")) {
                        Span__uset_shadow(this, (jx(Span__s_color_1(l_value)) or_break jtry_2));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("font")) {
                        Span__uset_family(this, (jr_str("Serif") if jt((jx(jm_equalsIgnoreCase_1(jr_str("times"), l_value)) or_break jtry_2)) else l_value));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("size")) {
                        Span__uset_size(this, jr_lmin(512, jr_lmax(1, (jx(Integer__s_parseInt_1(l_value)) or_break jtry_2))));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else if jr_seq(jswitch_4, jr_str("spacing")) {
                        Span__uset_spacing(this, jd2f(jd(jf((jx(Float__s_parseFloat_1(l_value)) or_break jtry_2)) / jf(jd2f(jl2d(jr_lmax(1, Span__uget_size(this))))))));
                        jr_tpop(jfm);
                        { break jsw_4; }
                    } else {
                        { return 0; }
                    }
                }
                { return 1; }
            }
            if jexc != 0 && (jr_catch(jcid_IllegalArgumentException)) {
                l_invalid: i64 = jr_excTake(); defer jr_ldrop(&l_invalid); jr_tpop(jfm);
                { return 0; }
            }
            if jexc != 0 { return 0; }
    return 0;
}
Span__m_attribute_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
    jfm := jr_enter();
    jbody: {
            l_font: i64 = jr_own(Font__new_3(Span__uget_family(this), Span__uget_style(this), Span__uget_size(this))); defer jr_ldrop(&l_font);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_addAttribute_4(l_text, TextAttribute__sget_FAMILY(), (jx(jm_getFamily_0(l_font)) or_break jbody), Span__uget_begin(this), Span__uget_end(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_addAttribute_4(l_text, TextAttribute__sget_SIZE(), Float__s_valueOf_1(jd2f(jl2d(Span__uget_size(this)))), Span__uget_begin(this), Span__uget_end(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_addAttribute_4(l_text, TextAttribute__sget_FOREGROUND(), (jx(Color__new_1(Span__uget_color(this))) or_break jbody), Span__uget_begin(this), Span__uget_end(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isBold_0(l_font)) or_break jbody)), jfm) {
                jm_addAttribute_4(l_text, TextAttribute__sget_WEIGHT(), TextAttribute__sget_WEIGHT_BOLD(), Span__uget_begin(this), Span__uget_end(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jm_isItalic_0(l_font)) or_break jbody)), jfm) {
                jm_addAttribute_4(l_text, TextAttribute__sget_POSTURE(), TextAttribute__sget_POSTURE_OBLIQUE(), Span__uget_begin(this), Span__uget_end(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf(Span__uget_spacing(this)) != jf(jd(0.0)))), jfm) {
                jm_addAttribute_4(l_text, TextAttribute__sget_TRACKING(), Float__s_valueOf_1(Span__uget_spacing(this)), Span__uget_begin(this), Span__uget_end(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

// jclass Line extends Object
// jfield Line layout start baseline
// jref Line layout
// jouter Line GDSwtRichText
Line__sinit: i64 = 0;
Line__clinit :: proc() -> i64 {
    if Line__sinit != 0 { return jr_classInitAgain(Line__sinit, "org.allbinary.game.init.GDSwtRichText$Line"); }
    Line__sinit = 1;
    Object__clinit();
    if jexc != 0 { Line__sinit = 2; }
    return 0;
}
Line__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Line__init_3 :: proc(this: i64, p_layout: i64, p_start: i64, p_baseline: i64) -> i64 {
    l_layout: i64 = p_layout;
    l_start: i64 = p_start;
    l_baseline: i64 = p_baseline;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Line__initFields(this);
    jfm := jr_enter();
            Line__uset_layout(this, l_layout);
            jr_tpop(jfm);
            Line__uset_start(this, l_start);
            jr_tpop(jfm);
            Line__uset_baseline(this, l_baseline);
            jr_tpop(jfm);
    return 0;
}
Line__new_3 :: proc(p_layout: i64, p_start: i64, p_baseline: i64) -> i64 {
    if Line__sinit != 1 { Line__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Line, jsize_Line);
    Line__init_3(this, p_layout, p_start, p_baseline);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Frame extends Object
// jfield Frame source signature width height pixels
// jref Frame source pixels
// jouter Frame GDSwtRichText
Frame__sinit: i64 = 0;
Frame__clinit :: proc() -> i64 {
    if Frame__sinit != 0 { return jr_classInitAgain(Frame__sinit, "org.allbinary.game.init.GDSwtRichText$Frame"); }
    Frame__sinit = 1;
    Object__clinit();
    if jexc != 0 { Frame__sinit = 2; }
    return 0;
}
Frame__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Frame__init_3 :: proc(this: i64, p_style: i64, p_source: i64, p_signature: i64) -> i64 {
    l_style: i64 = jr_own(p_style); defer jr_ldrop(&l_style);
    l_source: i64 = p_source;
    l_signature: i64 = p_signature;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Frame__initFields(this);
    jfm := jr_enter();
    jbody: {
            Frame__uset_source(this, l_source);
            jr_tpop(jfm);
            Frame__uset_signature(this, l_signature);
            jr_tpop(jfm);
            l_spans: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_spans);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_plain: i64 = jr_own(GDSwtRichText__s_parse_3(l_source, l_style, l_spans)); defer jr_ldrop(&l_plain);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_drawnStyles(l_style, (jx(jm_size_0(l_spans)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_text: i64 = jr_own(AttributedString__new_1((jr_str(" ") if jt((jx(jm_isEmpty_0(l_plain)) or_break jbody)) else l_plain))); defer jr_ldrop(&l_text);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_6 := jr_own(l_spans); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
                jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                    l_span: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_span); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_attribute_1(l_span, l_text);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isEmpty_0(l_plain)) or_break jbody)), jfm) {
                jm_addAttribute_2(l_text, TextAttribute__sget_FONT(), (jx(Font__new_3(jgetf_family(l_style), Font__sget_PLAIN(), (jx(jgetf_size(l_style)) or_break jbody))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_lines: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_lines);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_measure: i64 = jr_own(LineBreakMeasurer__new_2((jx(jm_getIterator_0(l_text)) or_break jbody), GDSwtRichText__sget_CONTEXT())); defer jr_ldrop(&l_measure);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = 2;
            l_widest: i64 = 1;
            l_widthLimit: i64 = (jr_lmin(jgetf_wrap(l_style), 4096) if jt(jb(jgetf_wrap(l_style) > 0)) else 4096);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            for jr_tv(jt(jb(jt(jb((jx(jm_getPosition_0(l_measure)) or_break jbody) < (jx(jm_length_0(l_plain)) or_break jbody))) && jt(jb(l_top < 4096)))), jfm) {
                l_first: i64 = jm_getPosition_0(l_measure);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jm_charAt_1(l_plain, l_first)) or_break jbody) == 10)), jfm) {
                    jm_setPosition_1(l_measure, ji(l_first + 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_top = ji(l_top + jgetf_size(l_style));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { continue; }
                }
                l_next: i64 = String__m_indexOfChar_2(l_plain, 10, l_first);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_layout: i64 = jr_own(jm_nextLayout_3(l_measure, jd2f(jl2d(l_widthLimit)), ((jx(jm_length_0(l_plain)) or_break jbody) if jt(jb(l_next < 0)) else l_next), 0)); defer jr_ldrop(&l_layout);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_top = ji(l_top + jr_d2i(Math__s_ceil_1(jm_getAscent_0(l_layout))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(l_lines, (jx(Line__new_3(l_layout, l_first, l_top)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_widest = jr_lmax(l_widest, jr_d2i(Math__s_ceil_1(jm_getAdvance_0(l_layout))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_top = ji(l_top + jr_d2i(Math__s_ceil_1(jd2f(jd(jf((jx(jm_getDescent_0(l_layout)) or_break jbody)) + jf(jm_getLeading_0(l_layout)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(l_next == (jx(jm_getPosition_0(l_measure)) or_break jbody))), jfm) {
                    jm_setPosition_1(l_measure, ji(l_next + 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            jsetf_drawnLines(l_style, (jx(jm_size_0(l_lines)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Frame__uset_width(this, jr_lmin(4104, ji(((l_widthLimit if jt(jb((jx(jgetf_wrap(l_style)) or_break jbody) > 0)) else l_widest)) + 8)));
            jr_tpop(jfm);
            Frame__uset_height(this, jr_lmin(4104, ji(l_top + 6)));
            jr_tpop(jfm);
            l_image: i64 = jr_own(BufferedImage__new_3(Frame__uget_width(this), Frame__uget_height(this), BufferedImage__sget_TYPE_INT_ARGB())); defer jr_ldrop(&l_image);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_g: i64 = jr_own(jm_createGraphics_0(l_image)); defer jr_ldrop(&l_g);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfin_8: {
            jtry_8: {
                jm_setRenderingHint_2(l_g, RenderingHints__sget_KEY_ANTIALIASING(), RenderingHints__sget_VALUE_ANTIALIAS_ON());
                jr_tpop(jfm);
                if jexc != 0 { break jtry_8; }
                jm_setRenderingHint_2(l_g, RenderingHints__sget_KEY_TEXT_ANTIALIASING(), RenderingHints__sget_VALUE_TEXT_ANTIALIAS_ON());
                jr_tpop(jfm);
                if jexc != 0 { break jtry_8; }
                if true {
                    jiterable_10 := jr_own(l_lines); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
                    jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
                    for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                        l_line: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_line); jr_tpop(jfm);
                        if jexc != 0 { break; }
                    l_layout: i64 = jr_own(jgetf_layout(l_line)); defer jr_ldrop(&l_layout);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_8; }
                    l_spare: i64 = jd2f(jd(jf(jd2f(jl2d(ji(Frame__uget_width(this) - 8)))) - jf(jm_getAdvance_0(l_layout))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_8; }
                    l_x: i64 = jd2f(jd(jf(jd(2.0)) + jf(((jd2f(jd(jf(l_spare) / jf(jd(2.0)))) if jt(jm_equals_1(jr_str("center"), (jx(jgetf_align(l_style)) or_break jtry_8))) else (l_spare if jt(jm_equals_1(jr_str("right"), (jx(jgetf_align(l_style)) or_break jtry_8))) else jd(0.0)))))));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_8; }
                    l_position: i64 = jr_own(AffineTransform__s_getTranslateInstance_2(l_x, (jx(jl2d(jgetf_baseline(l_line))) or_break jtry_8))); defer jr_ldrop(&l_position);
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_8; }
                    if true {
                        jiterable_11 := jr_own(l_spans); defer jr_ldrop(&jiterable_11); jr_tpop(jfm);
                        jiterator_11 := jr_own(jm_iterator_0(jiterable_11)); defer jr_ldrop(&jiterator_11); jr_tpop(jfm);
                        for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_11), jfm) != 0 {
                            l_span: i64 = jr_own(jm_next_0(jiterator_11)); defer jr_ldrop(&l_span); jr_tpop(jfm);
                            if jexc != 0 { break; }
                        if jr_tv(jt(jb(jt(jb((jx(jgetf_shadow(l_span)) or_break jtry_8) < 0)) && jt(jb((jx(jgetf_outline(l_span)) or_break jtry_8) < 0)))), jfm) {
                            { continue; }
                        }
                        l_start: i64 = jr_lmax(0, ji(jgetf_begin(l_span) - jgetf_start(l_line)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        l_end: i64 = jr_lmin(jm_getCharacterCount_0(l_layout), ji(jgetf_end(l_span) - jgetf_start(l_line)));
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        if jr_tv(jt(jb(l_start >= l_end)), jfm) {
                            { continue; }
                        }
                        l_glyphs: i64 = jr_own(jm_getOutline_1(l_layout, l_position)); defer jr_ldrop(&l_glyphs);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        l_selection: i64 = jr_own(jm_createTransformedShape_1(l_position, (jx(jm_getLogicalHighlightShape_2(l_layout, l_start, l_end)) or_break jtry_8))); defer jr_ldrop(&l_selection);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        jm_setClip_1(l_g, l_selection);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        if jr_tv(jt(jb((jx(jgetf_shadow(l_span)) or_break jtry_8) >= 0)), jfm) {
                            l_distance: i64 = (2 if jt(jgetf_markup(l_style)) else jgetf_distance(l_style));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            l_angle: i64 = (jd(jf(Math__sget_PI()) / jf(jd(4.0))) if jt(jgetf_markup(l_style)) else Math__s_toRadians_1(jgetf_direction(l_style)));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            l_shadow: i64 = jr_own(AffineTransform__s_getTranslateInstance_2(jd(jf(jl2d(l_distance)) * jf(Math__s_cos_1(l_angle))), jd(jf(jl2d(l_distance)) * jf(Math__s_sin_1(l_angle))))); defer jr_ldrop(&l_shadow);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            jm_setColor_1(l_g, (jx(Color__new_1((jx(jgetf_shadow(l_span)) or_break jtry_8))) or_break jtry_8));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            jm_fill_1(l_g, (jx(jm_createTransformedShape_1(l_shadow, l_glyphs)) or_break jtry_8));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                        }
                        if jr_tv(jt(jb((jx(jgetf_outline(l_span)) or_break jtry_8) >= 0)), jfm) {
                            jm_setColor_1(l_g, (jx(Color__new_1((jx(jgetf_outline(l_span)) or_break jtry_8))) or_break jtry_8));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            jm_setStroke_1(l_g, (jx(BasicStroke__new_1(jd2f(jd(jf(jd2f(jl2d(jr_lmax(1, (jx(jgetf_outlineWidth(l_style)) or_break jtry_8))))) * jf(jd(2.0)))))) or_break jtry_8));
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                            jm_draw_1(l_g, l_glyphs);
                            jr_tpop(jfm);
                            if jexc != 0 { break jtry_8; }
                        }
                        jm_setClip_1(l_g, 0);
                        jr_tpop(jfm);
                        if jexc != 0 { break jtry_8; }
                        }
                    }
                    if jexc != 0 { break jtry_8; }
                    jm_draw_3(l_layout, l_g, l_x, (jx(jd2f(jl2d(jgetf_baseline(l_line)))) or_break jtry_8));
                    jr_tpop(jfm);
                    if jexc != 0 { break jtry_8; }
                    }
                }
                if jexc != 0 { break jtry_8; }
            }
            }
            if true {
                jsave_8 := jr_excTake(); defer jr_ldrop(&jsave_8); jr_tpop(jfm);
                jm_dispose_0(l_g);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jexc == 0 { jexc = jsave_8; jsave_8 = 0; }
            }
            if jexc != 0 { return 0; }
            Frame__uset_pixels(this, (jx(jm_getData_0(((jx(jm_getDataBuffer_0((jx(jm_getRaster_0(l_image)) or_break jbody))) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}
Frame__new_3 :: proc(p_style: i64, p_source: i64, p_signature: i64) -> i64 {
    if Frame__sinit != 1 { Frame__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Frame, jsize_Frame);
    Frame__init_3(this, p_style, p_source, p_signature);
    if jexc != 0 { return 0; }
    return this;
}

