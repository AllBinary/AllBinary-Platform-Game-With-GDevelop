// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport java.util.Arrays
// jimport javax.microedition.lcdui.Graphics

// jclass GDViewControl extends Object
// jfield GDViewControl width size color trackHeight low high spacing value checkbox checked readOnly topAligned border left top right bottom outline thickness drawBorder pixels lineColor filledWidth
// jref GDViewControl pixels
// jprivate GDViewControl paintMeter_3
// jprivate GDViewControl edge_5
GDViewControl__sinit: i64 = 0;
GDViewControl__sv_EMPTY: i64 = 0;
GDViewControl__sget_EMPTY :: proc() -> i64 { if GDViewControl__sinit != 1 { GDViewControl__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDViewControl__sv_EMPTY); }
GDViewControl__sset_EMPTY :: proc(v: i64) -> i64 { if GDViewControl__sinit != 1 { GDViewControl__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDViewControl__sv_EMPTY, v); return v; }
GDViewControl__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDViewControl__sv_EMPTY, GDViewControl__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDViewControl__clinit :: proc() -> i64 {
    if GDViewControl__sinit != 0 { return jr_classInitAgain(GDViewControl__sinit, "org.allbinary.game.layer.GDViewControl"); }
    GDViewControl__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDViewControl__sinit = 2; return 0; }
    GDViewControl__sbody();
    if jexc != 0 { GDViewControl__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDViewControl__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDViewControl__uset_thickness(this, 1);
    jr_tpop(jfm);
    GDViewControl__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDViewControl__uset_filledWidth(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDViewControl__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDViewControl__initFields(this);
}
GDViewControl__new_0 :: proc() -> i64 {
    if GDViewControl__sinit != 1 { GDViewControl__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDViewControl, jsize_GDViewControl);
    GDViewControl__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDViewControl__m_meter_4 :: proc(this: i64, p_width: i64, p_height: i64, p_maximum: i64, p_value: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_maximum: i64 = p_maximum;
    l_value: i64 = p_value;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(l_width < 1)) || jt(jb(l_height < 1)))) || jt(jb(l_width > 4096)))) || jt(jb(l_height > 4096)))) || jt(jb(ji(l_width * l_height) > 4194304)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid continuous bar dimensions")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_slider_8(this, l_width, l_height, 1, 0x1877d3, jd(0.0), l_maximum, jd(0.0), l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDViewControl__uset_readOnly(this, 1);
        jr_tpop(jfm);
        GDViewControl__uset_topAligned(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_maximum_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDViewControl__uget_high(this), jfm); }
    return 0;
}
GDViewControl__m_isMeter_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDViewControl__uget_topAligned(this), jfm); }
    return 0;
}
GDViewControl__m_parseColor_1 :: proc(this: i64, p_tint: i64) -> i64 {
    l_tint: i64 = p_tint;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(GDRichText__s_rgb_1((jx(jm_replace_2(l_tint, jr_str(" "), jr_str(""))) or_break jbody)), jfm); }
    }
    return 0;
}
GDViewControl__m_slider_8 :: proc(this: i64, p_length: i64, p_height: i64, p_thumb: i64, p_tint: i64, p_minimum: i64, p_maximum: i64, p_interval: i64, p_initial: i64) -> i64 {
    l_length: i64 = p_length;
    l_height: i64 = p_height;
    l_thumb: i64 = p_thumb;
    l_tint: i64 = p_tint;
    l_minimum: i64 = p_minimum;
    l_maximum: i64 = p_maximum;
    l_interval: i64 = p_interval;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
        GDViewControl__uset_width(this, jr_lmax(1, l_length));
        jr_tpop(jfm);
        GDViewControl__uset_trackHeight(this, jr_lmax(1, l_height));
        jr_tpop(jfm);
        GDViewControl__uset_size(this, jr_lmax(1, l_thumb));
        jr_tpop(jfm);
        GDViewControl__uset_color(this, l_tint);
        jr_tpop(jfm);
        GDViewControl__uset_low(this, l_minimum);
        jr_tpop(jfm);
        GDViewControl__uset_high(this, l_maximum);
        jr_tpop(jfm);
        GDViewControl__uset_spacing(this, l_interval);
        jr_tpop(jfm);
        jm_setValue_1(this, l_initial);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDViewControl__m_checkbox_3 :: proc(this: i64, p_side: i64, p_tint: i64, p_initial: i64) -> i64 {
    l_side: i64 = p_side;
    l_tint: i64 = p_tint;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
        GDViewControl__uset_checkbox(this, 1);
        jr_tpop(jfm);
        GDViewControl__uset_color(this, l_tint);
        jr_tpop(jfm);
        GDViewControl__uset_size(this, l_side);
        jr_tpop(jfm);
        GDViewControl__uset_checked(this, l_initial);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_setChecked_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        GDViewControl__uset_checked(this, l_value);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_setReadOnly_1 :: proc(this: i64, p_readOnly: i64) -> i64 {
    l_readOnly: i64 = p_readOnly;
    jfm := jr_enter();
        GDViewControl__uset_readOnly(this, l_readOnly);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_checked_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDViewControl__uget_checked(this), jfm); }
    return 0;
}
GDViewControl__m_setValue_1 :: proc(this: i64, p_next: i64) -> i64 {
    l_next: i64 = p_next;
    jfm := jr_enter();
        GDViewControl__uset_value(this, jr_dmin(GDViewControl__uget_high(this), jr_dmax(GDViewControl__uget_low(this), l_next)));
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_setMaximum_1 :: proc(this: i64, p_maximum: i64) -> i64 {
    l_maximum: i64 = p_maximum;
    jfm := jr_enter();
        GDViewControl__uset_high(this, jr_dmax(GDViewControl__uget_low(this), l_maximum));
        jr_tpop(jfm);
        jm_setValue_1(this, GDViewControl__uget_value(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDViewControl__m_value_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDViewControl__uget_value(this), jfm); }
    return 0;
}
GDViewControl__m_contains_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        if jr_tv(jt(GDViewControl__uget_readOnly(this)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDViewControl__uget_checkbox(this)), jfm) {
            { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_x >= 0)) && jt(jb(l_y >= 0)))) && jt(jb(l_x < GDViewControl__uget_size(this))))) && jt(jb(l_y < GDViewControl__uget_size(this)))), jfm); }
        }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jnot(GDViewControl__uget_border(this))) && jt(jb(l_x >= jidiv(ji(0 - GDViewControl__uget_size(this)), 2))))) && jt(jb(l_x <= ji(GDViewControl__uget_width(this) + jidiv(GDViewControl__uget_size(this), 2)))))) && jt(jb(jr_iabs(l_y) <= GDViewControl__uget_size(this)))), jfm); }
    return 0;
}
GDViewControl__m_input_2 :: proc(this: i64, p_x: i64, p_press: i64) -> i64 {
    l_x: i64 = p_x;
    l_press: i64 = p_press;
    jfm := jr_enter();
        if jr_tv(jt(GDViewControl__uget_readOnly(this)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDViewControl__uget_checkbox(this)), jfm) {
            if jr_tv(jt(l_press), jfm) {
                GDViewControl__uset_checked(this, jnot(GDViewControl__uget_checked(this)));
                jr_tpop(jfm);
            }
            { return 0; }
        }
        l_offset: i64 = jd(jf(jd(jf(jl2d(l_x)) * jf((jd(jf(GDViewControl__uget_high(this)) - jf(GDViewControl__uget_low(this))))))) / jf(jl2d(GDViewControl__uget_width(this))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(GDViewControl__uget_spacing(this)) > jf(jd(0.0)))), jfm) {
            l_ticks: i64 = Math__s_round_1(jd(jf(l_offset) / jf(GDViewControl__uget_spacing(this))));
            jr_tpop(jfm);
            l_inverse: i64 = jd(jf(jd(1.0)) / jf(GDViewControl__uget_spacing(this)));
            jr_tpop(jfm);
            jm_setValue_1(this, jd(jf(GDViewControl__uget_low(this)) + jf(((jd(jf(jl2d(l_ticks)) / jf(l_inverse)) if jt(jb(jf(l_inverse) == jf(Math__s_rint_1(l_inverse)))) else jd(jf(jl2d(l_ticks)) * jf(GDViewControl__uget_spacing(this))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setValue_1(this, jd(jf(GDViewControl__uget_low(this)) + jf(l_offset)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDViewControl__m_rectangle_5 :: proc(this: i64, p_x1: i64, p_y1: i64, p_x2: i64, p_y2: i64, p_tint: i64) -> i64 {
    l_x1: i64 = p_x1;
    l_y1: i64 = p_y1;
    l_x2: i64 = p_x2;
    l_y2: i64 = p_y2;
    l_tint: i64 = p_tint;
    jfm := jr_enter();
        GDViewControl__uset_border(this, 1);
        jr_tpop(jfm);
        GDViewControl__uset_drawBorder(this, 1);
        jr_tpop(jfm);
        GDViewControl__uset_left(this, l_x1);
        jr_tpop(jfm);
        GDViewControl__uset_top(this, l_y1);
        jr_tpop(jfm);
        GDViewControl__uset_right(this, l_x2);
        jr_tpop(jfm);
        GDViewControl__uset_bottom(this, l_y2);
        jr_tpop(jfm);
        GDViewControl__uset_color(this, l_tint);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_beginFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDViewControl__uset_drawBorder(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDViewControl__m_paintMeter_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_filled: i64 = (ji(Math__s_round_1(jd(jf(jd(jf(jl2d(GDViewControl__uget_width(this))) * jf((jd(jf(GDViewControl__uget_value(this)) - jf(GDViewControl__uget_low(this))))))) / jf((jd(jf(GDViewControl__uget_high(this)) - jf(GDViewControl__uget_low(this)))))))) if jt(jb(jf(GDViewControl__uget_high(this)) > jf(GDViewControl__uget_low(this)))) else 0);
        jr_tpop(jfm);
        l_length: i64 = ji(GDViewControl__uget_width(this) * GDViewControl__uget_trackHeight(this));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(l_length != (jx(jr_alen(GDViewControl__uget_pixels(this))) or_break jbody))) || jt(jb(l_filled != GDViewControl__uget_filledWidth(this))))) || jt(jb(GDViewControl__uget_lineColor(this) != GDViewControl__uget_color(this))))), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(GDViewControl__uget_pixels(this))) or_break jbody) != l_length)), jfm) {
                GDViewControl__uset_pixels(this, (jx(jr_newArray(l_length)) or_break jbody));
                jr_tpop(jfm);
            }
            GDViewControl__uset_lineColor(this, GDViewControl__uget_color(this));
            jr_tpop(jfm);
            GDViewControl__uset_filledWidth(this, l_filled);
            jr_tpop(jfm);
            l_paint: i64 = (ji(0xff000000) | GDViewControl__uget_color(this));
            jr_tpop(jfm);
            if true {
                l_column: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_column = ji(l_column + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_column < GDViewControl__uget_width(this))), jfm) { break; }
                jr_aset(GDViewControl__uget_pixels(this), l_column, (l_paint if jt(jb(l_column < l_filled)) else 0x609ba9b8));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if true {
                l_offset: i64 = GDViewControl__uget_width(this); jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_offset = ji(l_offset + GDViewControl__uget_width(this)); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_offset < l_length)), jfm) { break; }
                jr_arraycopy(GDViewControl__uget_pixels(this), 0, GDViewControl__uget_pixels(this), l_offset, GDViewControl__uget_width(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        jm_drawRGB_8(l_graphics, GDViewControl__uget_pixels(this), 0, GDViewControl__uget_width(this), l_x, (l_y if jt(GDViewControl__uget_topAligned(this)) else ji(l_y - jidiv(GDViewControl__uget_trackHeight(this), 2))), GDViewControl__uget_width(this), GDViewControl__uget_trackHeight(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDViewControl__m_edge_5 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        l_left: i64 = jr_lmax(l_x, jm_getClipX_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = jr_lmax(l_y, jm_getClipY_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right: i64 = jr_lmin(ji(l_x + l_width), ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom: i64 = jr_lmin(ji(l_y + l_height), ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_left >= l_right)) || jt(jb(l_top >= l_bottom)))), jfm) {
            { return 0; }
        }
        l_length: i64 = ji((ji(l_right - l_left)) * (ji(l_bottom - l_top)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_length > (jx(jr_alen(GDViewControl__uget_pixels(this))) or_break jbody))) || jt(jb(GDViewControl__uget_lineColor(this) != GDViewControl__uget_color(this))))), jfm) {
            GDViewControl__uset_pixels(this, (jx(jr_newArray(l_length)) or_break jbody));
            jr_tpop(jfm);
            GDViewControl__uset_lineColor(this, GDViewControl__uget_color(this));
            jr_tpop(jfm);
            Arrays__s_fill_2(GDViewControl__uget_pixels(this), (ji(0xff000000) | GDViewControl__uget_color(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_drawRGB_8(l_graphics, GDViewControl__uget_pixels(this), 0, ji(l_right - l_left), l_left, l_top, ji(l_right - l_left), ji(l_bottom - l_top), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDViewControl__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDViewControl__uget_border(this)), jfm) {
            if jr_tv(jt(GDViewControl__uget_drawBorder(this)), jfm) {
                l_width: i64 = ji(GDViewControl__uget_right(this) - GDViewControl__uget_left(this));
                jr_tpop(jfm);
                l_height: i64 = ji(GDViewControl__uget_bottom(this) - GDViewControl__uget_top(this));
                jr_tpop(jfm);
                jm_edge_5(this, l_graphics, ji(l_x + GDViewControl__uget_left(this)), ji(l_y + GDViewControl__uget_top(this)), l_width, GDViewControl__uget_thickness(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_edge_5(this, l_graphics, ji(l_x + GDViewControl__uget_left(this)), ji(ji(l_y + GDViewControl__uget_bottom(this)) - GDViewControl__uget_thickness(this)), l_width, GDViewControl__uget_thickness(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_edge_5(this, l_graphics, ji(l_x + GDViewControl__uget_left(this)), ji(l_y + GDViewControl__uget_top(this)), GDViewControl__uget_thickness(this), l_height);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_edge_5(this, l_graphics, ji(ji(l_x + GDViewControl__uget_right(this)) - GDViewControl__uget_thickness(this)), ji(l_y + GDViewControl__uget_top(this)), GDViewControl__uget_thickness(this), l_height);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(GDViewControl__uget_readOnly(this)) && jt(jnot(GDViewControl__uget_checkbox(this))))) && jt((jb(jt(GDViewControl__uget_topAligned(this)) || jt(jb(GDViewControl__uget_trackHeight(this) >= GDViewControl__uget_size(this)))))))), jfm) {
            jm_paintMeter_3(this, l_graphics, l_x, l_y);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_radius: i64 = jidiv(GDViewControl__uget_size(this), 2);
        jr_tpop(jfm);
        l_width: i64 = (GDViewControl__uget_size(this) if jt(GDViewControl__uget_checkbox(this)) else ji(GDViewControl__uget_width(this) + GDViewControl__uget_size(this)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_width <= 0)) || jt(jb(GDViewControl__uget_size(this) <= 0)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDViewControl__uget_pixels(this))) or_break jbody) != ji(l_width * GDViewControl__uget_size(this)))), jfm) {
            GDViewControl__uset_pixels(this, (jx(jr_newArray(ji(l_width * GDViewControl__uget_size(this)))) or_break jbody));
            jr_tpop(jfm);
        }
        l_thumb: i64 = ji(l_radius + ((ji(Math__s_round_1(jd(jf(jd(jf(jl2d(GDViewControl__uget_width(this))) * jf((jd(jf(GDViewControl__uget_value(this)) - jf(GDViewControl__uget_low(this))))))) / jf((jd(jf(GDViewControl__uget_high(this)) - jf(GDViewControl__uget_low(this)))))))) if jt(jb(jf(GDViewControl__uget_high(this)) > jf(GDViewControl__uget_low(this)))) else 0)));
        jr_tpop(jfm);
        l_ink: i64 = (ji(0xff000000) | GDViewControl__uget_color(this));
        jr_tpop(jfm);
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_row < GDViewControl__uget_size(this))), jfm) { break; }
            if true {
                l_column: i64 = 0; jr_tpop(jfm);
                jfirst_4 := true;
                for {
                    if !jfirst_4 {
                        l_column = ji(l_column + 1); jr_tpop(jfm);
                    }
                    jfirst_4 = false;
                    if !jr_tv(jt(jb(l_column < l_width)), jfm) { break; }
                l_pixel: i64 = 0;
                if jr_tv(jt(GDViewControl__uget_checkbox(this)), jfm) {
                    l_edge: i64 = jb(jt(jb(jt(jb(jt(jb(l_row < 2)) || jt(jb(l_column < 2)))) || jt(jb(l_row >= ji(GDViewControl__uget_size(this) - 2))))) || jt(jb(l_column >= ji(GDViewControl__uget_size(this) - 2))));
                    jr_tpop(jfm);
                    l_tick: i64 = jb(jt(jb(jt(jb(jr_iabs(ji(ji(l_row + jr_iabs(ji(l_column - jidiv(GDViewControl__uget_size(this), 3)))) - jidiv(ji(GDViewControl__uget_size(this) * 2), 3))) <= 1)) && jt(jb(l_column >= jidiv(GDViewControl__uget_size(this), 6))))) && jt(jb(l_column < jidiv(ji(GDViewControl__uget_size(this) * 5), 6))));
                    jr_tpop(jfm);
                    l_pixel = (l_ink if jt(jb(jt(l_edge) || jt((jb(jt(GDViewControl__uget_checked(this)) && jt(jnot(l_tick))))))) else ji(0xffffffff));
                    jr_tpop(jfm);
                } else {
                    l_dx: i64 = ji(l_column - l_thumb);
                    jr_tpop(jfm);
                    l_dy: i64 = ji(l_row - l_radius);
                    jr_tpop(jfm);
                    if jr_tv(jt(jb(ji(ji(l_dx * l_dx) + ji(l_dy * l_dy)) <= ji(l_radius * l_radius))), jfm) {
                        l_pixel = l_ink;
                        jr_tpop(jfm);
                    } else if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_column >= l_radius)) && jt(jb(l_column < ji(l_width - l_radius))))) && jt(jb(l_row >= ji(l_radius - jidiv(GDViewControl__uget_trackHeight(this), 2)))))) && jt(jb(l_row < ji(ji(l_radius - jidiv(GDViewControl__uget_trackHeight(this), 2)) + GDViewControl__uget_trackHeight(this)))))), jfm) {
                        l_pixel = (l_ink if jt(jb(l_column < l_thumb)) else ji(0xff9ba9b8));
                        jr_tpop(jfm);
                    }
                }
                jr_aset(GDViewControl__uget_pixels(this), ji(ji(l_row * l_width) + l_column), l_pixel);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            }
        }
        jm_drawRGB_8(l_graphics, GDViewControl__uget_pixels(this), 0, l_width, (l_x if jt(GDViewControl__uget_checkbox(this)) else ji(l_x - l_radius)), (l_y if jt(GDViewControl__uget_checkbox(this)) else ji(l_y - l_radius)), l_width, GDViewControl__uget_size(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

