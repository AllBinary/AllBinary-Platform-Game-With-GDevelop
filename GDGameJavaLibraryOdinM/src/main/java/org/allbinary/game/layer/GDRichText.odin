// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics

// jclass GDRichText extends Object
// jfield GDRichText markup family align size fontScale fontPixels naturalWrap wrap color outline outlineWidth shadow shadowColor distance direction drawnLines drawnStyles
// jref GDRichText family align
GDRichText__sinit: i64 = 0;
GDRichText__sv_NONE: i64 = 0;
GDRichText__sget_NONE :: proc() -> i64 { if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDRichText__sv_NONE); }
GDRichText__sset_NONE :: proc(v: i64) -> i64 { if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDRichText__sv_NONE, v); return v; }
GDRichText__sv_renderer: i64 = 0;
GDRichText__sget_renderer :: proc() -> i64 { if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDRichText__sv_renderer); }
GDRichText__sset_renderer :: proc(v: i64) -> i64 { if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDRichText__sv_renderer, v); return v; }
GDRichText__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDRichText__sv_NONE, GDRichText__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDRichText__sv_renderer, Renderer__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRichText__clinit :: proc() -> i64 {
    if GDRichText__sinit != 0 { return jr_classInitAgain(GDRichText__sinit, "org.allbinary.game.layer.GDRichText"); }
    GDRichText__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRichText__sinit = 2; return 0; }
    GDRichText__sbody();
    if jexc != 0 { GDRichText__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDRichText__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRichText__uset_family(this, jr_str("Arial"));
    jr_tpop(jfm);
    GDRichText__uset_align(this, jr_str("left"));
    jr_tpop(jfm);
    GDRichText__uset_size(this, 24);
    jr_tpop(jfm);
    GDRichText__uset_fontScale(this, jd(1.0));
    jr_tpop(jfm);
    GDRichText__uset_fontPixels(this, jd(24.0));
    jr_tpop(jfm);
    GDRichText__uset_color(this, 0xffffff);
    jr_tpop(jfm);
    return 0;
}
GDRichText__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRichText__initFields(this);
}
GDRichText__new_0 :: proc() -> i64 {
    if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRichText, jsize_GDRichText);
    GDRichText__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRichText__s_install_1 :: proc(p_renderer: i64) -> i64 {
    if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } }
    l_renderer: i64 = p_renderer;
    jfm := jr_enter();
        GDRichText__sset_renderer(l_renderer);
        jr_tpop(jfm);
    return 0;
}
GDRichText__m_refreshDimensions_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDRichText__uset_size(this, jr_lmax(1, ji(Math__s_round_1(jd(jf(GDRichText__uget_fontPixels(this)) * jf(GDRichText__uget_fontScale(this)))))));
        jr_tpop(jfm);
        GDRichText__uset_wrap(this, jr_lmax(0, ji(Math__s_round_1(jd(jf(GDRichText__uget_naturalWrap(this)) * jf(GDRichText__uget_fontScale(this)))))));
        jr_tpop(jfm);
    return 0;
}
GDRichText__m_configure_5 :: proc(this: i64, p_font: i64, p_alignment: i64, p_fontSize: i64, p_color: i64, p_width: i64) -> i64 {
    l_font: i64 = p_font;
    l_alignment: i64 = p_alignment;
    l_fontSize: i64 = p_fontSize;
    l_color: i64 = p_color;
    l_width: i64 = p_width;
    jfm := jr_enter();
        GDRichText__uset_markup(this, 1);
        jr_tpop(jfm);
        GDRichText__uset_family(this, l_font);
        jr_tpop(jfm);
        GDRichText__uset_align(this, l_alignment);
        jr_tpop(jfm);
        GDRichText__uset_size(this, l_fontSize);
        jr_tpop(jfm);
        GDRichText__uset_fontPixels(this, jl2d(l_fontSize));
        jr_tpop(jfm);
        GDRichText__uset_naturalWrap(this, jl2d(l_width));
        jr_tpop(jfm);
        GDRichText__uset_color(this, l_color);
        jr_tpop(jfm);
        GDRichText__uset_wrap(this, l_width);
        jr_tpop(jfm);
    return 0;
}
GDRichText__m_configureOutlined_6 :: proc(this: i64, p_alignment: i64, p_fontSize: i64, p_color: i64, p_width: i64, p_strokeColor: i64, p_strokeWidth: i64) -> i64 {
    l_alignment: i64 = p_alignment;
    l_fontSize: i64 = p_fontSize;
    l_color: i64 = p_color;
    l_width: i64 = p_width;
    l_strokeColor: i64 = p_strokeColor;
    l_strokeWidth: i64 = p_strokeWidth;
    jfm := jr_enter();
    jbody: {
        jm_configure_5(this, GDRichText__uget_family(this), l_alignment, l_fontSize, l_color, l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRichText__uset_markup(this, 0);
        jr_tpop(jfm);
        GDRichText__uset_outline(this, (jx(GDRichText__s_rgb_1(l_strokeColor)) or_break jbody));
        jr_tpop(jfm);
        GDRichText__uset_outlineWidth(this, l_strokeWidth);
        jr_tpop(jfm);
    }
    return 0;
}
GDRichText__s_rgb_1 :: proc(p_value: i64) -> i64 {
    if GDRichText__sinit != 1 { GDRichText__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_startsWith_1(l_value, jr_str("#"))) or_break jbody)), jfm) {
            { return jr_tv(Integer__s_parseInt_2((jx(jm_substring_1(l_value, 1)) or_break jbody), 16), jfm); }
        }
        l_first: i64 = String__m_indexOfChar_1(l_value, 59);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_last: i64 = String__m_lastIndexOfChar_1(l_value, 59);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_first <= 0)) || jt(jb(l_first == l_last)))), jfm) {
            jthrow(IllegalArgumentException__new_1(l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv((((jishl((jx(Integer__s_parseInt_1((jx(jm_substring_2(l_value, 0, l_first)) or_break jbody))) or_break jbody), 16)) | (jishl((jx(Integer__s_parseInt_1((jx(jm_substring_2(l_value, ji(l_first + 1), l_last)) or_break jbody))) or_break jbody), 8))) | Integer__s_parseInt_1((jx(jm_substring_1(l_value, ji(l_last + 1))) or_break jbody))), jfm); }
    }
    return 0;
}
GDRichText__m_paint_4 :: proc(this: i64, p_graphics: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        { return jr_tv(jm_paint_5(GDRichText__sget_renderer(), this, l_graphics, l_layer, l_x, l_y), jfm); }
    return 0;
}

// jclass Renderer extends Object
// jouter Renderer GDRichText
Renderer__sinit: i64 = 0;
Renderer__clinit :: proc() -> i64 {
    if Renderer__sinit != 0 { return jr_classInitAgain(Renderer__sinit, "org.allbinary.game.layer.GDRichText$Renderer"); }
    Renderer__sinit = 1;
    Object__clinit();
    if jexc != 0 { Renderer__sinit = 2; }
    return 0;
}
Renderer__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Renderer__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Renderer__initFields(this);
}
Renderer__new_0 :: proc() -> i64 {
    if Renderer__sinit != 1 { Renderer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Renderer, jsize_Renderer);
    Renderer__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Renderer__m_paint_5 :: proc(this: i64, p_style: i64, p_graphics: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_style: i64 = p_style;
    l_graphics: i64 = p_graphics;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
            { return 0; }
    return 0;
}

