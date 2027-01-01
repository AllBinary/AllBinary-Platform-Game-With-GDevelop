// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashSet
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDRtsSelection extends Object
// jfield GDRtsSelection selected preview startX startY dragging additive subtractive
// jref GDRtsSelection selected preview
GDRtsSelection__sinit: i64 = 0;
GDRtsSelection__clinit :: proc() -> i64 {
    if GDRtsSelection__sinit != 0 { return jr_classInitAgain(GDRtsSelection__sinit, "org.allbinary.game.canvas.GDRtsSelection"); }
    GDRtsSelection__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRtsSelection__sinit = 2; }
    return 0;
}
GDRtsSelection__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRtsSelection__uset_selected(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDRtsSelection__uset_preview(this, HashSet__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRtsSelection__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRtsSelection__initFields(this);
}
GDRtsSelection__new_0 :: proc() -> i64 {
    if GDRtsSelection__sinit != 1 { GDRtsSelection__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRtsSelection, jsize_GDRtsSelection);
    GDRtsSelection__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRtsSelection__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDRtsSelection__uget_selected(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDRtsSelection__uget_preview(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRtsSelection__uset_dragging(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDRtsSelection__m_contains_2 :: proc(this: i64, p_unit: i64, p_pending: i64) -> i64 {
    l_unit: i64 = p_unit;
    l_pending: i64 = p_pending;
    jfm := jr_enter();
        { return jr_tv(jm_contains_1(((GDRtsSelection__uget_preview(this) if jt(l_pending) else GDRtsSelection__uget_selected(this))), l_unit), jfm); }
    return 0;
}
GDRtsSelection__m_update_9 :: proc(this: i64, p_state: i64, p_units: i64, p_painter: i64, p_x: i64, p_y: i64, p_button: i64, p_add: i64, p_subtract: i64, p_color: i64) -> i64 {
    l_state: i64 = p_state;
    l_units: i64 = p_units;
    l_painter: i64 = p_painter;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_button: i64 = p_button;
    l_add: i64 = p_add;
    l_subtract: i64 = p_subtract;
    l_color: i64 = p_color;
    jfm := jr_enter();
    jbody: {
        jm_beginFrame_0((jx(jm_control_0(l_painter)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_pressed: i64 = jm_pointerDown_1(l_state, l_button);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(l_pressed) && jt(jnot(GDRtsSelection__uget_dragging(this))))), jfm) {
            GDRtsSelection__uset_dragging(this, 1);
            jr_tpop(jfm);
            GDRtsSelection__uset_startX(this, l_x);
            jr_tpop(jfm);
            GDRtsSelection__uset_startY(this, l_y);
            jr_tpop(jfm);
            GDRtsSelection__uset_additive(this, (jx(jm_held_1(l_state, l_add)) or_break jbody));
            jr_tpop(jfm);
            GDRtsSelection__uset_subtractive(this, (jx(jm_held_1(l_state, l_subtract)) or_break jbody));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jnot(GDRtsSelection__uget_additive(this))) && jt(jnot(GDRtsSelection__uget_subtractive(this))))), jfm) {
                jm_clear_0(GDRtsSelection__uget_selected(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jnot(GDRtsSelection__uget_dragging(this))), jfm) {
            { return 0; }
        }
        l_left: i64 = jr_lmin(GDRtsSelection__uget_startX(this), l_x);
        jr_tpop(jfm);
        l_right: i64 = jr_lmax(GDRtsSelection__uget_startX(this), l_x);
        jr_tpop(jfm);
        l_top: i64 = jr_lmin(GDRtsSelection__uget_startY(this), l_y);
        jr_tpop(jfm);
        l_bottom: i64 = jr_lmax(GDRtsSelection__uget_startY(this), l_y);
        jr_tpop(jfm);
        l_box: i64 = jb(jt(jb(l_left != l_right)) && jt(jb(l_top != l_bottom)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(l_pressed) && jt(l_box))), jfm) {
            jm_rectangle_5((jx(jm_control_0(l_painter)) or_break jbody), l_left, l_top, l_right, l_bottom, l_color);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_clear_0(GDRtsSelection__uget_preview(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own(l_units); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_unit: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_unit); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_unit)) or_break jbody)), jfm) {
                jm_remove_1(GDRtsSelection__uget_selected(this), l_unit);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { continue; }
            }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_unit)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_centerX: i64 = ji((jx(jm_CenterX_0(l_anyType)) or_break jbody) - jm_spriteOriginX_0(l_unit));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_centerY: i64 = ji((jx(jm_CenterY_0(l_anyType)) or_break jbody) - jm_spriteOriginY_0(l_unit));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_contains: i64 = (jb(jt(jb(jt(jb(jt(jb(l_centerX >= l_left)) && jt(jb(l_centerX <= l_right)))) && jt(jb(l_centerY >= l_top)))) && jt(jb(l_centerY <= l_bottom))) if jt(l_box) else jm_pathContains_2(l_unit, l_x, l_y));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_contains), jfm) {
                jm_add_1(GDRtsSelection__uget_preview(this), l_unit);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot(l_pressed)), jfm) {
            if jr_tv(jt(GDRtsSelection__uget_subtractive(this)), jfm) {
                jm_removeAll_1(GDRtsSelection__uget_selected(this), GDRtsSelection__uget_preview(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_addAll_1(GDRtsSelection__uget_selected(this), GDRtsSelection__uget_preview(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_clear_0(GDRtsSelection__uget_preview(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDRtsSelection__uset_dragging(this, 0);
            jr_tpop(jfm);
        }
    }
    return 0;
}

