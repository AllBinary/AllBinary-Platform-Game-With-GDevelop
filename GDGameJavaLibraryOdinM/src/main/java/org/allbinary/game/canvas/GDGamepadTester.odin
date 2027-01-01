// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDWorldImage

// jclass GDGamepadTester extends Object
// jfield GDGamepadTester state controls sceneWidth sceneHeight width height player
// jref GDGamepadTester state controls
// jprivate GDGamepadTester draw_7
GDGamepadTester__sinit: i64 = 0;
GDGamepadTester__sv_NONE: i64 = 0;
GDGamepadTester__sget_NONE :: proc() -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDGamepadTester__sv_NONE); }
GDGamepadTester__sset_NONE :: proc(v: i64) -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDGamepadTester__sv_NONE, v); return v; }
GDGamepadTester__sv_CELL: i64 = 0;
GDGamepadTester__sget_CELL :: proc() -> i64 { return 100; }
GDGamepadTester__sset_CELL :: proc(v: i64) -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } GDGamepadTester__sv_CELL = v; return v; }
GDGamepadTester__sv_MARKER: i64 = 0;
GDGamepadTester__sget_MARKER :: proc() -> i64 { return 16; }
GDGamepadTester__sset_MARKER :: proc(v: i64) -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } GDGamepadTester__sv_MARKER = v; return v; }
GDGamepadTester__sv_TRAVEL: i64 = 0;
GDGamepadTester__sget_TRAVEL :: proc() -> i64 { return 34; }
GDGamepadTester__sset_TRAVEL :: proc(v: i64) -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } GDGamepadTester__sv_TRAVEL = v; return v; }
GDGamepadTester__sv_WHITE: i64 = 0;
GDGamepadTester__sget_WHITE :: proc() -> i64 { return 0xffffff; }
GDGamepadTester__sset_WHITE :: proc(v: i64) -> i64 { if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } } GDGamepadTester__sv_WHITE = v; return v; }
GDGamepadTester__clinit :: proc() -> i64 {
    if GDGamepadTester__sinit != 0 { return jr_classInitAgain(GDGamepadTester__sinit, "org.allbinary.game.canvas.GDGamepadTester"); }
    GDGamepadTester__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDGamepadTester__sv_NONE, jr_newArrayR(0));
    jr_tpop(jfm);
    GDGamepadTester__sv_CELL = 100;
    jr_tpop(jfm);
    GDGamepadTester__sv_MARKER = 16;
    jr_tpop(jfm);
    GDGamepadTester__sv_TRAVEL = 34;
    jr_tpop(jfm);
    GDGamepadTester__sv_WHITE = 0xffffff;
    jr_tpop(jfm);
    if jexc != 0 { GDGamepadTester__sinit = 2; }
    return 0;
}
GDGamepadTester__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDGamepadTester__uset_controls(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDGamepadTester__init_7 :: proc(this: i64, p_state: i64, p_player: i64, p_specs: i64, p_width: i64, p_height: i64, p_sceneWidth: i64, p_sceneHeight: i64) -> i64 {
    l_state: i64 = p_state;
    l_player: i64 = p_player;
    l_specs: i64 = p_specs;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_sceneWidth: i64 = p_sceneWidth;
    l_sceneHeight: i64 = p_sceneHeight;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDGamepadTester__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDGamepadTester__uset_state(this, l_state);
        jr_tpop(jfm);
        GDGamepadTester__uset_player(this, l_player);
        jr_tpop(jfm);
        GDGamepadTester__uset_width(this, l_width);
        jr_tpop(jfm);
        GDGamepadTester__uset_height(this, l_height);
        jr_tpop(jfm);
        GDGamepadTester__uset_sceneWidth(this, l_sceneWidth);
        jr_tpop(jfm);
        GDGamepadTester__uset_sceneHeight(this, l_sceneHeight);
        jr_tpop(jfm);
        if true {
            jiterable_1 := jr_own(l_specs); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_spec: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_spec); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jb(jt(jb((jx(jr_alen(l_spec)) or_break jbody) == 5)) && jt(jnot((jx(jm_isEmpty_0((jx(jr_aget(l_spec, 2)) or_break jbody))) or_break jbody))))), jfm) {
                jm_add_1(GDGamepadTester__uget_controls(this), (jx(Control__new_2(l_state, l_spec)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGamepadTester__new_7 :: proc(p_state: i64, p_player: i64, p_specs: i64, p_width: i64, p_height: i64, p_sceneWidth: i64, p_sceneHeight: i64) -> i64 {
    if GDGamepadTester__sinit != 1 { GDGamepadTester__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGamepadTester, jsize_GDGamepadTester);
    GDGamepadTester__init_7(this, p_state, p_player, p_specs, p_width, p_height, p_sceneWidth, p_sceneHeight);
    if jexc != 0 { return 0; }
    return this;
}
GDGamepadTester__m_connected_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jnot(jm_isEmpty_0((jx(jm_gamepadType_1(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this))) or_break jbody))), jfm); }
    }
    return 0;
}
GDGamepadTester__m_direction_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_buttonHeld_2(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), jr_str("Right"))) or_break jbody)), jfm) {
            { return jr_ret(jr_str("Right"), jfm); }
        }
        if jr_tv(jt((jx(jm_buttonHeld_2(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), jr_str("Left"))) or_break jbody)), jfm) {
            { return jr_ret(jr_str("Left"), jfm); }
        }
        if jr_tv(jt((jx(jm_buttonHeld_2(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), jr_str("Down"))) or_break jbody)), jfm) {
            { return jr_ret(jr_str("Down"), jfm); }
        }
        if jr_tv(jt((jx(jm_buttonHeld_2(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), jr_str("Up"))) or_break jbody)), jfm) {
            { return jr_ret(jr_str("Up"), jfm); }
        }
        { return jr_ret(jr_str("Default"), jfm); }
    }
    return 0;
}
GDGamepadTester__m_offset_2 :: proc(this: i64, p_right: i64, p_vertical: i64) -> i64 {
    l_right: i64 = p_right;
    l_vertical: i64 = p_vertical;
    jfm := jr_enter();
        { return jr_tv(Math__s_roundFloat_1(jd2f(jd(jf(jd2f(jl2d(GDGamepadTester__sget_TRAVEL()))) * jf(jm_axisValue_3(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), (jr_str("Right") if jt(l_right) else jr_str("Left")), (jr_str("Vertical") if jt(l_vertical) else jr_str("Horizontal"))))))), jfm); }
    return 0;
}
GDGamepadTester__m_draw_7 :: proc(this: i64, p_graphics: i64, p_control: i64, p_left: i64, p_top: i64, p_scale: i64, p_alpha: i64, p_direction: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_control: i64 = p_control;
    l_left: i64 = p_left;
    l_top: i64 = p_top;
    l_scale: i64 = p_scale;
    l_alpha: i64 = p_alpha;
    l_direction: i64 = p_direction;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("Dpad"), (jx(jgetf_name(l_control)) or_break jbody))) or_break jbody)) && jt(jnot((jx(jm_equals_1(l_direction, (jx(jgetf_frame(l_control)) or_break jbody))) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_down: i64 = jm_buttonHeld_2(GDGamepadTester__uget_state(this), GDGamepadTester__uget_player(this), (jx(jgetf_button(l_control)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = jgetf_x(l_control);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jgetf_y(l_control);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_w: i64 = GDGamepadTester__sget_CELL();
        jr_tpop(jfm);
        l_h: i64 = GDGamepadTester__sget_CELL();
        jr_tpop(jfm);
        if jr_tv(jt((jx(jm_equals_1(jr_str("Cursor"), (jx(jgetf_frame(l_control)) or_break jbody))) or_break jbody)), jfm) {
            l_right: i64 = jm_equals_1(jr_str("RightStick"), (jx(jgetf_name(l_control)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_w = GDGamepadTester__sget_MARKER();
            jr_tpop(jfm);
            l_h = GDGamepadTester__sget_MARKER();
            jr_tpop(jfm);
            l_x = ji(l_x + ji(jidiv((ji(GDGamepadTester__sget_CELL() - l_w)), 2) + jm_offset_2(this, l_right, 0)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y = ji(l_y + ji(jidiv((ji(GDGamepadTester__sget_CELL() - l_h)), 2) + jm_offset_2(this, l_right, 1)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("Bar"), (jx(jgetf_frame(l_control)) or_break jbody))) or_break jbody)), jfm) {
            if jr_tv(jt(jnot(l_down)), jfm) {
                { return 0; }
            }
            l_x = ji(l_x + 14);
            jr_tpop(jfm);
            l_y = ji(l_y + 90);
            jr_tpop(jfm);
            l_w = 72;
            jr_tpop(jfm);
            l_h = 6;
            jr_tpop(jfm);
        }
        l_screenX: i64 = ji(l_left + ji(Math__s_round_1(jd(jf(jl2d(l_x)) * jf(l_scale)))));
        jr_tpop(jfm);
        l_screenY: i64 = ji(l_top + ji(Math__s_round_1(jd(jf(jl2d(l_y)) * jf(l_scale)))));
        jr_tpop(jfm);
        l_screenW: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_w)) * jf(l_scale))));
        jr_tpop(jfm);
        l_screenH: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_h)) * jf(l_scale))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(l_down) && jt(jnot((jx(jm_equals_1(jr_str("Bar"), (jx(jgetf_frame(l_control)) or_break jbody))) or_break jbody))))), jfm) {
            jm_setColor_1(l_graphics, ji(0xfff7bd53));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_fillRect_4(l_graphics, l_screenX, l_screenY, l_screenW, l_screenH);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_alpha == 255)) && jt(jb(l_screenW == (jx(jm_getWidth_0((jx(jm_getSource_0((jx(jgetf_image(l_control)) or_break jbody))) or_break jbody))) or_break jbody))))) && jt(jb(l_screenH == (jx(jm_getHeight_0((jx(jm_getSource_0((jx(jgetf_image(l_control)) or_break jbody))) or_break jbody))) or_break jbody))))), jfm) {
            jm_drawImage_4(l_graphics, (jx(jm_getSource_0((jx(jgetf_image(l_control)) or_break jbody))) or_break jbody), l_screenX, l_screenY, (Graphics__sget_LEFT() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_draw_7((jx(jgetf_image(l_control)) or_break jbody), l_graphics, l_screenX, l_screenY, 0, l_screenW, l_screenH, (jishl(l_alpha, 24) | GDGamepadTester__sget_WHITE()));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDGamepadTester__m_paint_4 :: proc(this: i64, p_graphics: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        l_alpha: i64 = jr_d2i(jgetf_opacity(jgetf_gdObject(l_layer)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_alpha <= 0)), jfm) {
            { return 0; }
        }
        l_availableWidth: i64 = jm_getClipWidth_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_availableHeight: i64 = jm_getClipHeight_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_scale: i64 = (jr_dmin(jd(1.0), jr_dmin(jd(jf(jl2d(l_availableWidth)) / jf(jl2d(GDGamepadTester__uget_sceneWidth(this)))), jd(jf(jl2d(l_availableHeight)) / jf(jl2d(GDGamepadTester__uget_sceneHeight(this)))))) if jt(jb(jt(jb(jt(jb(jt(jb(GDGamepadTester__uget_sceneWidth(this) > 0)) && jt(jb(GDGamepadTester__uget_sceneHeight(this) > 0)))) && jt(jb(l_availableWidth > 0)))) && jt(jb(l_availableHeight > 0)))) else jd(1.0));
        jr_tpop(jfm);
        l_left: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_x)) * jf(l_scale))));
        jr_tpop(jfm);
        l_top: i64 = ji(Math__s_round_1(jd(jf(jl2d(l_y)) * jf(l_scale))));
        jr_tpop(jfm);
        l_oldColor: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_oldFont: i64 = jr_own(jm_getFont_0(l_graphics)); defer jr_ldrop(&l_oldFont);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jfin_2: {
        jtry_2: {
            l_online: i64 = jm_connected_0(this);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_setColor_1(l_graphics, (ji(0xff404040) if jt(l_online) else ji(0xff292929)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_fillRect_4(l_graphics, l_left, l_top, ji(Math__s_round_1(jd(jf(jl2d(GDGamepadTester__uget_width(this))) * jf(l_scale)))), ji(Math__s_round_1(jd(jf(jl2d(GDGamepadTester__uget_height(this))) * jf(l_scale)))));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            l_direction: i64 = jr_own(jm_direction_0(this)); defer jr_ldrop(&l_direction);
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            if true {
                jiterable_4 := jr_own(GDGamepadTester__uget_controls(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                    l_control: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_control); jr_tpop(jfm);
                    if jexc != 0 { break; }
                jm_draw_7(this, l_graphics, l_control, l_left, l_top, l_scale, l_alpha, l_direction);
                jr_tpop(jfm);
                if jexc != 0 { break jtry_2; }
                }
            }
            if jexc != 0 { break jtry_2; }
            l_center: i64 = ji(l_left + ji(Math__s_round_1(jd(jf(jd(65.0)) * jf(l_scale)))));
            jr_tpop(jfm);
            jm_setColor_1(l_graphics, (ji(0xffe4e4e4) if jt(l_online) else ji(0xff989898)));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_BOLD(), jr_lmax(12, jr_d2i((jd(jf(jd(46.0)) * jf(l_scale))))))) or_break jtry_2));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_drawString_4(l_graphics, jr_concat(jr_str("P"), jr_strOfLong(GDGamepadTester__uget_player(this))), l_center, ji(l_top + jr_d2i((jd(jf(jd(53.0)) * jf(l_scale))))), (Graphics__sget_HCENTER() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_setFont_1(l_graphics, (jx(Font__s_getFont_3(Font__sget_FACE_SYSTEM(), Font__sget_STYLE_PLAIN(), jr_lmax(9, jr_d2i((jd(jf(jd(16.0)) * jf(l_scale))))))) or_break jtry_2));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
            jm_drawString_4(l_graphics, (jr_str("Connected") if jt(l_online) else jr_str("Disconnected")), l_center, ji(l_top + jr_d2i((jd(jf(jd(123.0)) * jf(l_scale))))), (Graphics__sget_HCENTER() | Graphics__sget_TOP()));
            jr_tpop(jfm);
            if jexc != 0 { break jtry_2; }
        }
        }
        if true {
            jsave_2 := jr_excTake(); defer jr_ldrop(&jsave_2); jr_tpop(jfm);
            jm_setFont_1(l_graphics, l_oldFont);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setColor_1(l_graphics, l_oldColor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jexc == 0 { jexc = jsave_2; jsave_2 = 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

// jclass Control extends Object
// jfield Control name frame button x y image
// jref Control name frame button image
// jouter Control GDGamepadTester
Control__sinit: i64 = 0;
Control__clinit :: proc() -> i64 {
    if Control__sinit != 0 { return jr_classInitAgain(Control__sinit, "org.allbinary.game.canvas.GDGamepadTester$Control"); }
    Control__sinit = 1;
    Object__clinit();
    if jexc != 0 { Control__sinit = 2; }
    return 0;
}
Control__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Control__init_2 :: proc(this: i64, p_state: i64, p_spec: i64) -> i64 {
    l_state: i64 = p_state;
    l_spec: i64 = p_spec;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Control__initFields(this);
    jfm := jr_enter();
    jbody: {
            Control__uset_name(this, (jx(jr_aget(l_spec, 0)) or_break jbody));
            jr_tpop(jfm);
            Control__uset_frame(this, (jx(jr_aget(l_spec, 1)) or_break jbody));
            jr_tpop(jfm);
            Control__uset_image(this, (jx(jr_aget(jm_worldImage_1(l_state, (jx(jr_aget(l_spec, 2)) or_break jbody)), 0)) or_break jbody));
            jr_tpop(jfm);
            Control__uset_x(this, jr_d2i((jx(Double__s_parseDouble_1((jx(jr_aget(l_spec, 3)) or_break jbody))) or_break jbody)));
            jr_tpop(jfm);
            Control__uset_y(this, jr_d2i((jx(Double__s_parseDouble_1((jx(jr_aget(l_spec, 4)) or_break jbody))) or_break jbody)));
            jr_tpop(jfm);
            if jr_tv(jt((jx(jm_endsWith_1(Control__uget_name(this), jr_str("_Button"))) or_break jbody)), jfm) {
                Control__uset_button(this, (jx(jm_substring_2(Control__uget_name(this), 0, ji((jx(jm_length_0(Control__uget_name(this))) or_break jbody) - 7))) or_break jbody));
                jr_tpop(jfm);
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("LeftTrigger"), Control__uget_name(this))) or_break jbody)), jfm) {
                Control__uset_button(this, jr_str("LT"));
                jr_tpop(jfm);
            } else if jr_tv(jt((jx(jm_equals_1(jr_str("RightTrigger"), Control__uget_name(this))) or_break jbody)), jfm) {
                Control__uset_button(this, jr_str("RT"));
                jr_tpop(jfm);
            } else {
                Control__uset_button(this, Control__uget_name(this));
                jr_tpop(jfm);
            }
    }
    return 0;
}
Control__new_2 :: proc(p_state: i64, p_spec: i64) -> i64 {
    if Control__sinit != 1 { Control__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Control, jsize_Control);
    Control__init_2(this, p_state, p_spec);
    if jexc != 0 { return 0; }
    return this;
}

