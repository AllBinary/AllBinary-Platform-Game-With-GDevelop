// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layer
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.Image

// jclass GDScrollView extends Object
// jfield GDScrollView width height track thumb stride limit pixels view pointer start initial thumbDrag page offset
// jref GDScrollView pixels view
// jprivate GDScrollView thumbY_1
GDScrollView__sinit: i64 = 0;
GDScrollView__sv_EMPTY: i64 = 0;
GDScrollView__sget_EMPTY :: proc() -> i64 { if GDScrollView__sinit != 1 { GDScrollView__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDScrollView__sv_EMPTY); }
GDScrollView__sset_EMPTY :: proc(v: i64) -> i64 { if GDScrollView__sinit != 1 { GDScrollView__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDScrollView__sv_EMPTY, v); return v; }
GDScrollView__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDScrollView__sv_EMPTY, GDScrollView__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDScrollView__clinit :: proc() -> i64 {
    if GDScrollView__sinit != 0 { return jr_classInitAgain(GDScrollView__sinit, "org.allbinary.game.layer.GDScrollView"); }
    GDScrollView__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDScrollView__sinit = 2; return 0; }
    GDScrollView__sbody();
    if jexc != 0 { GDScrollView__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDScrollView__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDScrollView__uset_pixels(this, jr_newArray(0));
    jr_tpop(jfm);
    GDScrollView__uset_view(this, jr_newArray(0));
    jr_tpop(jfm);
    GDScrollView__uset_pointer(this, (-1));
    jr_tpop(jfm);
    return 0;
}
GDScrollView__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDScrollView__initFields(this);
    return 0;
}
GDScrollView__new_0 :: proc() -> i64 {
    if GDScrollView__sinit != 1 { GDScrollView__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDScrollView, jsize_GDScrollView);
    GDScrollView__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDScrollView__init_5 :: proc(this: i64, p_asset: i64, p_width: i64, p_height: i64, p_track: i64, p_thumb: i64) -> i64 {
    l_asset: i64 = p_asset;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_track: i64 = p_track;
    l_thumb: i64 = p_thumb;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDScrollView__initFields(this);
    jfm := jr_enter();
    jbody: {
        l_atlas: i64 = jr_own(GDWorldImage__s_load_1(l_asset)); defer jr_ldrop(&l_atlas);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDScrollView__uset_width(this, l_width);
        jr_tpop(jfm);
        GDScrollView__uset_height(this, l_height);
        jr_tpop(jfm);
        GDScrollView__uset_track(this, l_track);
        jr_tpop(jfm);
        GDScrollView__uset_thumb(this, l_thumb);
        jr_tpop(jfm);
        GDScrollView__uset_stride(this, (jx(jm_getWidth_0(l_atlas)) or_break jbody));
        jr_tpop(jfm);
        GDScrollView__uset_limit(this, ji((jx(jm_getHeight_0(l_atlas)) or_break jbody) - l_height));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(GDScrollView__uget_limit(this) < 0)) || jt(jb(GDScrollView__uget_stride(this) < ji(l_width + l_track))))) || jt(jb(l_thumb > l_height)))), jfm) {
            jthrow(IllegalArgumentException__new_1(l_asset));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDScrollView__uset_pixels(this, (jx(jr_newArray(ji(GDScrollView__uget_stride(this) * jm_getHeight_0(l_atlas)))) or_break jbody));
        jr_tpop(jfm);
        GDScrollView__uset_view(this, (jx(jr_newArray(ji(l_width * l_height))) or_break jbody));
        jr_tpop(jfm);
        jm_getRGB_7(l_atlas, GDScrollView__uget_pixels(this), 0, GDScrollView__uget_stride(this), 0, 0, GDScrollView__uget_stride(this), (jx(jm_getHeight_0(l_atlas)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDScrollView__new_5 :: proc(p_asset: i64, p_width: i64, p_height: i64, p_track: i64, p_thumb: i64) -> i64 {
    if GDScrollView__sinit != 1 { GDScrollView__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDScrollView, jsize_GDScrollView);
    GDScrollView__init_5(this, p_asset, p_width, p_height, p_track, p_thumb);
    if jexc != 0 { return 0; }
    return this;
}
GDScrollView__m_position_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDScrollView__uget_offset(this), jfm); }
    return 0;
}
GDScrollView__m_range_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDScrollView__uget_limit(this), jfm); }
    return 0;
}
GDScrollView__m_thumbY_1 :: proc(this: i64, p_position: i64) -> i64 {
    l_position: i64 = p_position;
    jfm := jr_enter();
        { return jr_tv((0 if jt(jb(GDScrollView__uget_limit(this) == 0)) else Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(l_position))) * jf(jd2f(jl2d((ji(GDScrollView__uget_height(this) - GDScrollView__uget_thumb(this))))))))) / jf(jd2f(jl2d(GDScrollView__uget_limit(this)))))))), jfm); }
    return 0;
}
GDScrollView__m_drag_5 :: proc(this: i64, p_id: i64, p_x: i64, p_y: i64, p_currentY: i64, p_released: i64) -> i64 {
    l_id: i64 = p_id;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_currentY: i64 = p_currentY;
    l_released: i64 = p_released;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(GDScrollView__uget_limit(this) == 0)) || jt(jb(l_x < 0)))) || jt(jb(l_y < 0)))) || jt(jb(l_x >= GDScrollView__uget_width(this))))) || jt(jb(l_y >= GDScrollView__uget_height(this))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(GDScrollView__uget_pointer(this) == (-1))), jfm) {
            GDScrollView__uset_pointer(this, l_id);
            jr_tpop(jfm);
            GDScrollView__uset_initial(this, GDScrollView__uget_offset(this));
            jr_tpop(jfm);
            GDScrollView__uset_start(this, l_y);
            jr_tpop(jfm);
            GDScrollView__uset_thumbDrag(this, jb(jt(jb(GDScrollView__uget_track(this) > 0)) && jt(jb(l_x >= ji(GDScrollView__uget_width(this) - GDScrollView__uget_track(this))))));
            jr_tpop(jfm);
            l_top: i64 = jm_thumbY_1(this, GDScrollView__uget_offset(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDScrollView__uset_page(this, jb(jt(GDScrollView__uget_thumbDrag(this)) && jt((jb(jt(jb(l_y < l_top)) || jt(jb(l_y >= ji(l_top + GDScrollView__uget_thumb(this)))))))));
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb(GDScrollView__uget_pointer(this) != l_id)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDScrollView__uget_page(this)), jfm) {
            if jr_tv(jt(l_released), jfm) {
                GDScrollView__uset_offset(this, (0 if jt(jb(l_currentY < (jx(jm_thumbY_1(this, GDScrollView__uget_initial(this))) or_break jbody))) else GDScrollView__uget_limit(this)));
                jr_tpop(jfm);
            }
        } else {
            l_delta: i64 = ji(l_currentY - GDScrollView__uget_start(this));
            jr_tpop(jfm);
            l_change: i64 = (Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(l_delta))) * jf(jd2f(jl2d(GDScrollView__uget_limit(this))))))) / jf(jd2f(jl2d(jr_lmax(1, ji(GDScrollView__uget_height(this) - GDScrollView__uget_thumb(this))))))))) if jt(GDScrollView__uget_thumbDrag(this)) else ji(0 - l_delta));
            jr_tpop(jfm);
            GDScrollView__uset_offset(this, jr_lmax(0, jr_lmin(GDScrollView__uget_limit(this), ji(GDScrollView__uget_initial(this) + l_change))));
            jr_tpop(jfm);
        }
        if jr_tv(jt(l_released), jfm) {
            GDScrollView__uset_pointer(this, (-1));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDScrollView__m_end_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDScrollView__uset_pointer(this, (-1));
        jr_tpop(jfm);
    return 0;
}
GDScrollView__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_position: i64 = GDScrollView__uget_offset(this);
        jr_tpop(jfm);
        l_top: i64 = jm_thumbY_1(this, l_position);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_textWidth: i64 = ji(GDScrollView__uget_width(this) - GDScrollView__uget_track(this));
        jr_tpop(jfm);
        if true {
            l_row: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_row = ji(l_row + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_row < GDScrollView__uget_height(this))), jfm) { break; }
            l_dest: i64 = ji(l_row * GDScrollView__uget_width(this));
            jr_tpop(jfm);
            jr_arraycopy(GDScrollView__uget_pixels(this), ji((ji(l_position + l_row)) * GDScrollView__uget_stride(this)), GDScrollView__uget_view(this), l_dest, l_textWidth);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(GDScrollView__uget_track(this) == 0)), jfm) {
                { continue; }
            }
            jr_arraycopy(GDScrollView__uget_pixels(this), ji(ji(l_row * GDScrollView__uget_stride(this)) + l_textWidth), GDScrollView__uget_view(this), ji(l_dest + l_textWidth), GDScrollView__uget_track(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_row >= l_top)) && jt(jb(l_row < ji(l_top + GDScrollView__uget_thumb(this)))))), jfm) {
                l_start: i64 = ji(ji((ji(l_row - l_top)) * GDScrollView__uget_stride(this)) + GDScrollView__uget_width(this));
                jr_tpop(jfm);
                if true {
                    l_col: i64 = 0; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_col = ji(l_col + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_col < GDScrollView__uget_track(this))), jfm) { break; }
                    l_color: i64 = jr_aget(GDScrollView__uget_pixels(this), ji(l_start + l_col));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb((jiushr(l_color, 24)) > 127)), jfm) {
                        jr_aset(GDScrollView__uget_view(this), ji(ji(l_dest + l_textWidth) + l_col), l_color);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
            }
            }
        }
        jm_drawRGB_8(l_graphics, GDScrollView__uget_view(this), 0, GDScrollView__uget_width(this), l_x, l_y, GDScrollView__uget_width(this), GDScrollView__uget_height(this), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}

