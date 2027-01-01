// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDWorldImage extends Object
// jfield GDWorldImage source width height original suppliedFrame rotated lastWidth lastHeight lastAngle panelPixels panelWidth panelHeight panelBorders tiledPanel lastAlpha translucent repeated lastTint
// jref GDWorldImage source original rotated panelPixels panelBorders translucent repeated
// jprivate GDWorldImage tileImage_1
// jprivate GDWorldImage repeatedTile_0
GDWorldImage__sinit: i64 = 0;
GDWorldImage__sv_loader: i64 = 0;
GDWorldImage__sget_loader :: proc() -> i64 { if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDWorldImage__sv_loader); }
GDWorldImage__sset_loader :: proc(v: i64) -> i64 { if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDWorldImage__sv_loader, v); return v; }
GDWorldImage__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDWorldImage__sv_loader, Source__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDWorldImage__clinit :: proc() -> i64 {
    if GDWorldImage__sinit != 0 { return jr_classInitAgain(GDWorldImage__sinit, "org.allbinary.game.layer.GDWorldImage"); }
    GDWorldImage__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDWorldImage__sinit = 2; return 0; }
    GDWorldImage__sbody();
    if jexc != 0 { GDWorldImage__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDWorldImage__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDWorldImage__uset_original(this, jr_newArray(0));
    jr_tpop(jfm);
    GDWorldImage__uset_rotated(this, jr_newArray(0));
    jr_tpop(jfm);
    GDWorldImage__uset_lastAngle(this, (-1));
    jr_tpop(jfm);
    GDWorldImage__uset_panelPixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDWorldImage__uset_panelBorders(this, jr_newArray(0));
    jr_tpop(jfm);
    GDWorldImage__uset_lastAlpha(this, 255);
    jr_tpop(jfm);
    GDWorldImage__uset_translucent(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDWorldImage__uset_repeated(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDWorldImage__uset_lastTint(this, ji(0xffffffff));
    jr_tpop(jfm);
    return 0;
}
GDWorldImage__m_setFrame_1 :: proc(this: i64, p_pixels: i64) -> i64 {
    l_pixels: i64 = p_pixels;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(l_pixels)) or_break jbody) != ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Incorrect frame dimensions")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jr_alen(GDWorldImage__uget_original(this)) != (jx(jr_alen(l_pixels)) or_break jbody))), jfm) {
            GDWorldImage__uset_original(this, (jx(jr_newArray(jr_alen(l_pixels))) or_break jbody));
            jr_tpop(jfm);
        }
        jr_arraycopy(l_pixels, 0, GDWorldImage__uget_original(this), 0, (jx(jr_alen(l_pixels)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDWorldImage__uset_suppliedFrame(this, 1);
        jr_tpop(jfm);
        GDWorldImage__uset_lastAngle(this, (-1));
        jr_tpop(jfm);
    }
    return 0;
}
GDWorldImage__s_install_1 :: proc(p_loader: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    l_loader: i64 = p_loader;
    jfm := jr_enter();
        GDWorldImage__sset_loader(l_loader);
        jr_tpop(jfm);
    return 0;
}
GDWorldImage__s_load_1 :: proc(p_resource: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    l_resource: i64 = p_resource;
    jfm := jr_enter();
        { return jr_ret(jm_load_1(GDWorldImage__sget_loader(), l_resource), jfm); }
    return 0;
}
GDWorldImage__init_1 :: proc(this: i64, p_resource: i64) -> i64 {
    l_resource: i64 = p_resource;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDWorldImage__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDWorldImage__uset_source(this, (jx(GDWorldImage__s_load_1(l_resource)) or_break jbody));
        jr_tpop(jfm);
        GDWorldImage__uset_width(this, (jx(jm_getWidth_0(GDWorldImage__uget_source(this))) or_break jbody));
        jr_tpop(jfm);
        GDWorldImage__uset_height(this, (jx(jm_getHeight_0(GDWorldImage__uget_source(this))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDWorldImage__new_1 :: proc(p_resource: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWorldImage, jsize_GDWorldImage);
    GDWorldImage__init_1(this, p_resource);
    if jexc != 0 { return 0; }
    return this;
}
GDWorldImage__m_getSource_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDWorldImage__uget_source(this), jfm); }
    return 0;
}
GDWorldImage__init_b_1 :: proc(this: i64, p_image: i64) -> i64 {
    l_image: i64 = p_image;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDWorldImage__initFields(this);
    jfm := jr_enter();
    jbody: {
        GDWorldImage__uset_source(this, l_image);
        jr_tpop(jfm);
        GDWorldImage__uset_width(this, (jx(jm_getWidth_0(l_image)) or_break jbody));
        jr_tpop(jfm);
        GDWorldImage__uset_height(this, (jx(jm_getHeight_0(l_image)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDWorldImage__new_b_1 :: proc(p_image: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDWorldImage, jsize_GDWorldImage);
    GDWorldImage__init_b_1(this, p_image);
    if jexc != 0 { return 0; }
    return this;
}
GDWorldImage__m_filter_3 :: proc(this: i64, p_type: i64, p_amount: i64, p_color: i64) -> i64 {
    l_type: i64 = p_type;
    l_amount: i64 = p_amount;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        l_pixels: i64 = jr_own(jr_newArray(ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))); defer jr_ldrop(&l_pixels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = jr_own(jr_newArray(jr_alen(l_pixels))); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_getRGB_7(GDWorldImage__uget_source(this), l_pixels, 0, GDWorldImage__uget_width(this), 0, 0, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_lmax(1, jr_lmin(l_amount, jr_lmax(GDWorldImage__uget_width(this), GDWorldImage__uget_height(this))));
        jr_tpop(jfm);
        l_pixelate: i64 = jm_equals_1(l_type, jr_str("Pixelate"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_y: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_y = ji(l_y + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_y < GDWorldImage__uget_height(this))), jfm) { break; }
            if true {
                l_x: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_x = ji(l_x + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_x < GDWorldImage__uget_width(this))), jfm) { break; }
                l_index: i64 = ji(ji(l_y * GDWorldImage__uget_width(this)) + l_x);
                jr_tpop(jfm);
                if jr_tv(jt(l_pixelate), jfm) {
                    l_sx: i64 = jr_lmin(ji(GDWorldImage__uget_width(this) - 1), ji(ji(jidiv(l_x, l_size) * l_size) + jidiv(l_size, 2)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_sy: i64 = jr_lmin(ji(GDWorldImage__uget_height(this) - 1), ji(ji(jidiv(l_y, l_size) * l_size) + jidiv(l_size, 2)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(l_result, l_index, (jx(jr_aget(l_pixels, ji(ji(l_sy * GDWorldImage__uget_width(this)) + l_sx))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jr_aset(l_result, l_index, (jx(jr_aget(l_pixels, l_index)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jiushr((jx(jr_aget(l_pixels, l_index)) or_break jbody), 24)) > 0)), jfm) {
                        { continue; }
                    }
                    if true {
                        l_row: i64 = jr_lmax(0, ji(l_y - l_size)); jr_tpop(jfm);
                        jfirst_3 := true;
                        for {
                            if !jfirst_3 {
                                l_row = ji(l_row + 1); jr_tpop(jfm);
                            }
                            jfirst_3 = false;
                            if !jr_tv(jt(jb(l_row <= jr_lmin(ji(GDWorldImage__uget_height(this) - 1), ji(l_y + l_size)))), jfm) { break; }
                        if true {
                            l_col: i64 = jr_lmax(0, ji(l_x - l_size)); jr_tpop(jfm);
                            jfirst_4 := true;
                            for {
                                if !jfirst_4 {
                                    l_col = ji(l_col + 1); jr_tpop(jfm);
                                }
                                jfirst_4 = false;
                                if !jr_tv(jt(jb(l_col <= jr_lmin(ji(GDWorldImage__uget_width(this) - 1), ji(l_x + l_size)))), jfm) { break; }
                            if jr_tv(jt(jb(jt(jb(ji(ji((ji(l_col - l_x)) * (ji(l_col - l_x))) + ji((ji(l_row - l_y)) * (ji(l_row - l_y)))) <= ji(l_size * l_size))) && jt(jb((jiushr((jx(jr_aget(l_pixels, ji(ji(l_row * GDWorldImage__uget_width(this)) + l_col))) or_break jbody), 24)) > 0)))), jfm) {
                                jr_aset(l_result, l_index, l_color);
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                                { break; }
                            }
                            }
                        }
                        if jr_tv(jt(jb((jx(jr_aget(l_result, l_index)) or_break jbody) == l_color)), jfm) {
                            { break; }
                        }
                        }
                    }
                }
                }
            }
            }
        }
        { return jr_ret(GDWorldImage__new_b_1((jx(Image__s_createRGBImage_4(l_result, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this), 1)) or_break jbody)), jfm); }
    }
    return 0;
}
GDWorldImage__s_panelCoordinate_6 :: proc(p_position: i64, p_span: i64, p_sourceSpan: i64, p_start: i64, p_end: i64, p_tiled: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    l_position: i64 = p_position;
    l_span: i64 = p_span;
    l_sourceSpan: i64 = p_sourceSpan;
    l_start: i64 = p_start;
    l_end: i64 = p_end;
    l_tiled: i64 = p_tiled;
    jfm := jr_enter();
        l_first: i64 = jr_lmax(0, jr_lmin(l_start, jr_lmin(l_sourceSpan, l_span)));
        jr_tpop(jfm);
        l_last: i64 = jr_lmax(0, jr_lmin(l_end, ji(jr_lmin(l_sourceSpan, l_span) - l_first)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_position < l_first)), jfm) {
            { return jr_tv(l_position, jfm); }
        }
        if jr_tv(jt(jb(l_position >= ji(l_span - l_last))), jfm) {
            { return jr_tv(ji(l_sourceSpan - (ji(l_span - l_position))), jfm); }
        }
        l_center: i64 = ji(ji(l_sourceSpan - l_first) - l_last);
        jr_tpop(jfm);
        if jr_tv(jt(jb(l_center <= 0)), jfm) {
            { return jr_tv(jr_lmin(l_first, ji(l_sourceSpan - 1)), jfm); }
        }
        { return jr_tv(ji(l_first + ((jirem((ji(l_position - l_first)), l_center) if jt(l_tiled) else jidiv(ji((ji(l_position - l_first)) * l_center), (ji(ji(l_span - l_first) - l_last)))))), jfm); }
    return 0;
}
GDWorldImage__m_panel_7 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_w: i64, p_h: i64, p_borders: i64, p_tiled: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    l_borders: i64 = p_borders;
    l_tiled: i64 = p_tiled;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_w <= 0)) || jt(jb(l_h <= 0)))) || jt(jb(jlmul(l_w, l_h) > 4194304)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(GDWorldImage__uget_panelWidth(this) != l_w)) || jt(jb(GDWorldImage__uget_panelHeight(this) != l_h)))) || jt(jb(GDWorldImage__uget_panelBorders(this) != l_borders)))) || jt(jb(GDWorldImage__uget_tiledPanel(this) != l_tiled)))), jfm) {
            if jr_tv(jt(jb((jx(jr_alen(GDWorldImage__uget_original(this))) or_break jbody) == 0)), jfm) {
                GDWorldImage__uset_original(this, (jx(jr_newArray(ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))) or_break jbody));
                jr_tpop(jfm);
                jm_getRGB_7(GDWorldImage__uget_source(this), GDWorldImage__uget_original(this), 0, GDWorldImage__uget_width(this), 0, 0, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb((jx(jr_alen(GDWorldImage__uget_panelPixels(this))) or_break jbody) != ji(l_w * l_h))), jfm) {
                GDWorldImage__uset_panelPixels(this, (jx(jr_newArray(ji(l_w * l_h))) or_break jbody));
                jr_tpop(jfm);
            }
            if true {
                l_row: i64 = 0; jr_tpop(jfm);
                jfirst_5 := true;
                for {
                    if !jfirst_5 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_5 = false;
                    if !jr_tv(jt(jb(l_row < l_h)), jfm) { break; }
                l_sy: i64 = GDWorldImage__s_panelCoordinate_6(l_row, l_h, GDWorldImage__uget_height(this), jr_aget(l_borders, 1), (jx(jr_aget(l_borders, 3)) or_break jbody), l_tiled);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_col: i64 = 0; jr_tpop(jfm);
                    jfirst_6 := true;
                    for {
                        if !jfirst_6 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_6 = false;
                        if !jr_tv(jt(jb(l_col < l_w)), jfm) { break; }
                    l_sx: i64 = GDWorldImage__s_panelCoordinate_6(l_col, l_w, GDWorldImage__uget_width(this), jr_aget(l_borders, 0), (jx(jr_aget(l_borders, 2)) or_break jbody), l_tiled);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(GDWorldImage__uget_panelPixels(this), ji(ji(l_row * l_w) + l_col), (jx(jr_aget(GDWorldImage__uget_original(this), ji(ji(l_sy * GDWorldImage__uget_width(this)) + l_sx))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            GDWorldImage__uset_panelWidth(this, l_w);
            jr_tpop(jfm);
            GDWorldImage__uset_panelHeight(this, l_h);
            jr_tpop(jfm);
            GDWorldImage__uset_panelBorders(this, l_borders);
            jr_tpop(jfm);
            GDWorldImage__uset_tiledPanel(this, l_tiled);
            jr_tpop(jfm);
        }
        jm_drawRGB_8(l_graphics, GDWorldImage__uget_panelPixels(this), 0, l_w, l_x, l_y, l_w, l_h, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDWorldImage__m_tileImage_1 :: proc(this: i64, p_opacity: i64) -> i64 {
    l_opacity: i64 = p_opacity;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_opacity >= 255)), jfm) {
            { return jr_ret(GDWorldImage__uget_source(this), jfm); }
        }
        if jr_tv(jt(jb(GDWorldImage__uget_lastAlpha(this) != l_opacity)), jfm) {
            l_tinted: i64 = jr_own(jr_newArray(ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))); defer jr_ldrop(&l_tinted);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_getRGB_7(GDWorldImage__uget_source(this), l_tinted, 0, GDWorldImage__uget_width(this), 0, 0, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_7 := true;
                for {
                    if !jfirst_7 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_7 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_tinted)) or_break jbody))), jfm) { break; }
                l_alpha: i64 = jidiv(ji((jiushr(jr_aget(l_tinted, l_i), 24)) * l_opacity), 255);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jr_aset(l_tinted, l_i, ((((jx(jr_aget(l_tinted, l_i)) or_break jbody) & 0xffffff)) | (jishl(l_alpha, 24))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            GDWorldImage__uset_translucent(this, jr_arrayOfR([]i64{(jx(Image__s_createRGBImage_4(l_tinted, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this), 1)) or_break jbody)}));
            jr_tpop(jfm);
            GDWorldImage__uset_lastAlpha(this, l_opacity);
            jr_tpop(jfm);
        }
        { return jr_ret(jr_aget(GDWorldImage__uget_translucent(this), 0), jfm); }
    }
    return 0;
}
GDWorldImage__m_repeatedTile_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb((jx(jr_alen(GDWorldImage__uget_repeated(this))) or_break jbody) == 0)), jfm) {
            l_width: i64 = ji(jidiv(256, GDWorldImage__uget_width(this)) * GDWorldImage__uget_width(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_height: i64 = ji(jidiv(256, GDWorldImage__uget_height(this)) * GDWorldImage__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_sourcePixels: i64 = jr_own(jr_newArray(ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))); defer jr_ldrop(&l_sourcePixels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_getRGB_7(GDWorldImage__uget_source(this), l_sourcePixels, 0, GDWorldImage__uget_width(this), 0, 0, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_pixels: i64 = jr_own(jr_newArray(ji(l_width * l_height))); defer jr_ldrop(&l_pixels);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_y: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_y = ji(l_y + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_y < l_height)), jfm) { break; }
                if true {
                    l_x: i64 = 0; jr_tpop(jfm);
                    jfirst_9 := true;
                    for {
                        if !jfirst_9 {
                            l_x = ji(l_x + GDWorldImage__uget_width(this)); jr_tpop(jfm);
                        }
                        jfirst_9 = false;
                        if !jr_tv(jt(jb(l_x < l_width)), jfm) { break; }
                    jr_arraycopy(l_sourcePixels, ji(((jx(jirem(l_y, GDWorldImage__uget_height(this))) or_break jbody)) * GDWorldImage__uget_width(this)), l_pixels, ji(ji(l_y * l_width) + l_x), GDWorldImage__uget_width(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            GDWorldImage__uset_repeated(this, jr_arrayOfR([]i64{(jx(Image__s_createRGBImage_4(l_pixels, l_width, l_height, 1)) or_break jbody)}));
            jr_tpop(jfm);
        }
        { return jr_ret(jr_aget(GDWorldImage__uget_repeated(this), 0), jfm); }
    }
    return 0;
}
GDWorldImage__m_tile_8 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_w: i64, p_h: i64, p_offsetX: i64, p_offsetY: i64, p_opacity: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    l_opacity: i64 = p_opacity;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(l_opacity <= 0)), jfm) {
            { return 0; }
        }
        l_repeat: i64 = jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jnot(GDWorldImage__uget_suppliedFrame(this))) && jt(jb(l_opacity >= 255)))) && jt(jb(GDWorldImage__uget_width(this) > 0)))) && jt(jb(GDWorldImage__uget_height(this) > 0)))) && jt(jb(GDWorldImage__uget_width(this) <= 128)))) && jt(jb(GDWorldImage__uget_height(this) <= 128)))) && jt(jb(jlmul(l_w, l_h) > jlmul(256, 256))));
        jr_tpop(jfm);
        l_tile: i64 = jr_own((GDWorldImage__uget_source(this) if jt(GDWorldImage__uget_suppliedFrame(this)) else (jm_repeatedTile_0(this) if jt(l_repeat) else jm_tileImage_1(this, l_opacity)))); defer jr_ldrop(&l_tile);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_tileWidth: i64 = jm_getWidth_0(l_tile);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_tileHeight: i64 = jm_getHeight_0(l_tile);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = jr_lmax(l_x, jm_getClipX_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = jr_lmax(l_y, jm_getClipY_0(l_graphics));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right: i64 = jr_lmin(ji(l_x + l_w), ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom: i64 = jr_lmin(ji(l_y + l_h), ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_row: i64 = l_top; jr_tpop(jfm);
            jfirst_10 := true;
            for {
                jfirst_10 = false;
                if !jr_tv(jt(jb(l_row < l_bottom)), jfm) { break; }
            l_sy: i64 = Math__s_floorMod_2(ji(ji(l_row - l_y) + l_offsetY), l_tileHeight);
            jr_tpop(jfm);
            l_rows: i64 = jr_lmin(ji(l_tileHeight - l_sy), ji(l_bottom - l_row));
            jr_tpop(jfm);
            if true {
                l_col: i64 = l_left; jr_tpop(jfm);
                jfirst_11 := true;
                for {
                    jfirst_11 = false;
                    if !jr_tv(jt(jb(l_col < l_right)), jfm) { break; }
                l_sx: i64 = Math__s_floorMod_2(ji(ji(l_col - l_x) + l_offsetX), l_tileWidth);
                jr_tpop(jfm);
                l_columns: i64 = jr_lmin(ji(l_tileWidth - l_sx), ji(l_right - l_col));
                jr_tpop(jfm);
                if jr_tv(jt(GDWorldImage__uget_suppliedFrame(this)), jfm) {
                    jm_drawRGB_8(l_graphics, GDWorldImage__uget_original(this), ji(ji(l_sy * l_tileWidth) + l_sx), l_tileWidth, l_col, l_row, l_columns, l_rows, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_drawRegion_9(l_graphics, l_tile, l_sx, l_sy, l_columns, l_rows, 0, l_col, l_row, (Graphics__sget_LEFT() | Graphics__sget_TOP()));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                l_col = ji(l_col + l_columns);
                jr_tpop(jfm);
                }
            }
            l_row = ji(l_row + l_rows);
            jr_tpop(jfm);
            }
        }
    }
    return 0;
}
GDWorldImage__m_region_7 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_maskX: i64, p_maskY: i64, p_maskWidth: i64, p_maskHeight: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_maskX: i64 = p_maskX;
    l_maskY: i64 = p_maskY;
    l_maskWidth: i64 = p_maskWidth;
    l_maskHeight: i64 = p_maskHeight;
    jfm := jr_enter();
        l_left: i64 = jr_lmax(l_x, l_maskX);
        jr_tpop(jfm);
        l_top: i64 = jr_lmax(l_y, l_maskY);
        jr_tpop(jfm);
        l_right: i64 = jr_lmin(ji(l_x + GDWorldImage__uget_width(this)), ji(l_maskX + l_maskWidth));
        jr_tpop(jfm);
        l_bottom: i64 = jr_lmin(ji(l_y + GDWorldImage__uget_height(this)), ji(l_maskY + l_maskHeight));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_left < l_right)) && jt(jb(l_top < l_bottom)))), jfm) {
            jm_drawRegion_9(l_graphics, GDWorldImage__uget_source(this), ji(l_left - l_x), ji(l_top - l_y), ji(l_right - l_left), ji(l_bottom - l_top), 0, l_left, l_top, (Graphics__sget_LEFT() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDWorldImage__s_tint_2 :: proc(p_pixel: i64, p_tint: i64) -> i64 {
    if GDWorldImage__sinit != 1 { GDWorldImage__clinit(); if jexc != 0 { return 0; } }
    l_pixel: i64 = p_pixel;
    l_tint: i64 = p_tint;
    jfm := jr_enter();
        if jr_tv(jt(jb(l_tint == ji(0xffffffff))), jfm) {
            { return jr_tv(l_pixel, jfm); }
        }
        l_alpha: i64 = jidiv(ji((jiushr(l_pixel, 24)) * (jiushr(l_tint, 24))), 255);
        jr_tpop(jfm);
        l_red: i64 = jidiv(ji(((jishr(l_pixel, 16) & 255)) * ((jishr(l_tint, 16) & 255))), 255);
        jr_tpop(jfm);
        l_green: i64 = jidiv(ji(((jishr(l_pixel, 8) & 255)) * ((jishr(l_tint, 8) & 255))), 255);
        jr_tpop(jfm);
        l_blue: i64 = jidiv(ji(((l_pixel & 255)) * ((l_tint & 255))), 255);
        jr_tpop(jfm);
        { return jr_tv((((jishl(l_alpha, 24) | jishl(l_red, 16)) | jishl(l_green, 8)) | l_blue), jfm); }
    return 0;
}
GDWorldImage__m_draw_6 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_angle: i64, p_w: i64, p_h: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_angle: i64 = p_angle;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    jfm := jr_enter();
        jm_draw_7(this, l_graphics, l_x, l_y, l_angle, l_w, l_h, ji(0xffffffff));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDWorldImage__m_draw_7 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64, p_angle: i64, p_w: i64, p_h: i64, p_tint: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_angle: i64 = p_angle;
    l_w: i64 = p_w;
    l_h: i64 = p_h;
    l_tint: i64 = p_tint;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_w <= 0)) || jt(jb(l_h <= 0)))), jfm) {
            { return 0; }
        }
        l_heading: i64 = Math__s_floorMod_2(l_angle, 360);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(GDWorldImage__uget_suppliedFrame(this)) && jt(jb(l_heading == 0)))) && jt(jb(l_w == GDWorldImage__uget_width(this))))) && jt(jb(l_h == GDWorldImage__uget_height(this))))) && jt(jb(l_tint == ji(0xffffffff))))), jfm) {
            jm_drawRGB_8(l_graphics, GDWorldImage__uget_original(this), 0, l_w, l_x, l_y, l_w, l_h, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot(GDWorldImage__uget_suppliedFrame(this))) && jt((jb(jt((jb(jt(jb(jt(jb(jt(jb(l_tint == ji(0xffffffff))) && jt(jb(l_heading == 0)))) && jt(jb(l_w == GDWorldImage__uget_width(this))))) && jt(jb(l_h == GDWorldImage__uget_height(this)))))) || jt(jb(jlmul(l_w, l_h) > 1048576))))))), jfm) {
            l_left: i64 = jr_lmax(l_x, jm_getClipX_0(l_graphics));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_top: i64 = jr_lmax(l_y, jm_getClipY_0(l_graphics));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = jr_lmin(ji(l_x + GDWorldImage__uget_width(this)), ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + jm_getClipWidth_0(l_graphics)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom: i64 = jr_lmin(ji(l_y + GDWorldImage__uget_height(this)), ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + jm_getClipHeight_0(l_graphics)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_left < l_right)) && jt(jb(l_top < l_bottom)))), jfm) {
                jm_drawRegion_9(l_graphics, GDWorldImage__uget_source(this), ji(l_left - l_x), ji(l_top - l_y), ji(l_right - l_left), ji(l_bottom - l_top), 0, l_left, l_top, (Graphics__sget_LEFT() | Graphics__sget_TOP()));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        l_columns: i64 = (l_w if jt(jb(l_heading == 0)) else jr_d2i(Math__s_ceil_1(Math__s_hypot_2(jl2d(l_w), jl2d(l_h)))));
        jr_tpop(jfm);
        l_rows: i64 = (l_h if jt(jb(l_heading == 0)) else l_columns);
        jr_tpop(jfm);
        l_drawX: i64 = ji(l_x + jidiv((ji(l_w - l_columns)), 2));
        jr_tpop(jfm);
        l_drawY: i64 = ji(l_y + jidiv((ji(l_h - l_rows)), 2));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(ji(l_drawX + l_columns) <= (jx(jm_getClipX_0(l_graphics)) or_break jbody))) || jt(jb(ji(l_drawY + l_rows) <= (jx(jm_getClipY_0(l_graphics)) or_break jbody))))) || jt(jb(l_drawX >= ji((jx(jm_getClipX_0(l_graphics)) or_break jbody) + (jx(jm_getClipWidth_0(l_graphics)) or_break jbody)))))) || jt(jb(l_drawY >= ji((jx(jm_getClipY_0(l_graphics)) or_break jbody) + (jx(jm_getClipHeight_0(l_graphics)) or_break jbody)))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDWorldImage__uget_original(this))) or_break jbody) == 0)), jfm) {
            GDWorldImage__uset_original(this, (jx(jr_newArray(ji(GDWorldImage__uget_width(this) * GDWorldImage__uget_height(this)))) or_break jbody));
            jr_tpop(jfm);
            jm_getRGB_7(GDWorldImage__uget_source(this), GDWorldImage__uget_original(this), 0, GDWorldImage__uget_width(this), 0, 0, GDWorldImage__uget_width(this), GDWorldImage__uget_height(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb((jx(jr_alen(GDWorldImage__uget_rotated(this))) or_break jbody) != ji(l_columns * l_rows))), jfm) {
            GDWorldImage__uset_rotated(this, (jx(jr_newArray(ji(l_columns * l_rows))) or_break jbody));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(GDWorldImage__uget_lastAngle(this) != l_heading)) || jt(jb(GDWorldImage__uget_lastWidth(this) != l_w)))) || jt(jb(GDWorldImage__uget_lastHeight(this) != l_h)))) || jt(jb(GDWorldImage__uget_lastTint(this) != l_tint)))), jfm) {
            l_cos: i64 = Math__s_cos_1(Math__s_toRadians_1(jl2d(l_heading)));
            jr_tpop(jfm);
            l_sin: i64 = Math__s_sin_1(Math__s_toRadians_1(jl2d(l_heading)));
            jr_tpop(jfm);
            if true {
                l_row: i64 = 0; jr_tpop(jfm);
                jfirst_12 := true;
                for {
                    if !jfirst_12 {
                        l_row = ji(l_row + 1); jr_tpop(jfm);
                    }
                    jfirst_12 = false;
                    if !jr_tv(jt(jb(l_row < l_rows)), jfm) { break; }
                l_dy: i64 = jd(jf(jd(jf(jl2d(l_row)) + jf(jd(0.5)))) - jf(jd(jf(jl2d(l_rows)) * jf(jd(0.5)))));
                jr_tpop(jfm);
                if true {
                    l_col: i64 = 0; jr_tpop(jfm);
                    jfirst_13 := true;
                    for {
                        if !jfirst_13 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_13 = false;
                        if !jr_tv(jt(jb(l_col < l_columns)), jfm) { break; }
                    l_dx: i64 = jd(jf(jd(jf(jl2d(l_col)) + jf(jd(0.5)))) - jf(jd(jf(jl2d(l_columns)) * jf(jd(0.5)))));
                    jr_tpop(jfm);
                    l_sx: i64 = jr_d2i(Math__s_floor_1(jd(jf(jd(jf(jl2d(GDWorldImage__uget_width(this))) * jf(jd(0.5)))) + jf(jd(jf(jd(jf((jd(jf(jd(jf(l_cos) * jf(l_dx))) + jf(jd(jf(l_sin) * jf(l_dy)))))) * jf(jl2d(GDWorldImage__uget_width(this))))) / jf(jl2d(l_w)))))));
                    jr_tpop(jfm);
                    l_sy: i64 = jr_d2i(Math__s_floor_1(jd(jf(jd(jf(jl2d(GDWorldImage__uget_height(this))) * jf(jd(0.5)))) + jf(jd(jf(jd(jf((jd(jf(jd(jf(jd(-jf(l_sin))) * jf(l_dx))) + jf(jd(jf(l_cos) * jf(l_dy)))))) * jf(jl2d(GDWorldImage__uget_height(this))))) / jf(jl2d(l_h)))))));
                    jr_tpop(jfm);
                    jr_aset(GDWorldImage__uget_rotated(this), ji(ji(l_row * l_columns) + l_col), (0 if jt(jb(jt(jb(jt(jb(jt(jb(l_sx < 0)) || jt(jb(l_sy < 0)))) || jt(jb(l_sx >= GDWorldImage__uget_width(this))))) || jt(jb(l_sy >= GDWorldImage__uget_height(this))))) else (jx(GDWorldImage__s_tint_2((jx(jr_aget(GDWorldImage__uget_original(this), ji(ji(l_sy * GDWorldImage__uget_width(this)) + l_sx))) or_break jbody), l_tint)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
            GDWorldImage__uset_lastWidth(this, l_w);
            jr_tpop(jfm);
            GDWorldImage__uset_lastHeight(this, l_h);
            jr_tpop(jfm);
            GDWorldImage__uset_lastAngle(this, l_heading);
            jr_tpop(jfm);
            GDWorldImage__uset_lastTint(this, l_tint);
            jr_tpop(jfm);
        }
        jm_drawRGB_8(l_graphics, GDWorldImage__uget_rotated(this), 0, l_columns, l_drawX, l_drawY, l_columns, l_rows, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Source extends Object
// jouter Source GDWorldImage
Source__sinit: i64 = 0;
Source__clinit :: proc() -> i64 {
    if Source__sinit != 0 { return jr_classInitAgain(Source__sinit, "org.allbinary.game.layer.GDWorldImage$Source"); }
    Source__sinit = 1;
    Object__clinit();
    if jexc != 0 { Source__sinit = 2; }
    return 0;
}
Source__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Source__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Source__initFields(this);
}
Source__new_0 :: proc() -> i64 {
    if Source__sinit != 1 { Source__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Source, jsize_Source);
    Source__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Source__m_load_1 :: proc(this: i64, p_resource: i64) -> i64 {
    l_resource: i64 = p_resource;
    jfm := jr_enter();
            { return jr_ret(Image__s_createImage_1(jr_concat(jr_str("/"), l_resource)), jfm); }
    return 0;
}

