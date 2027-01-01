// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.graphics.GPoint

// jclass GDRelativePointer extends Object
// jfield GDRelativePointer active contact releaseWithContact contactId x y sampled dx dy touchSpeed
GDRelativePointer__sinit: i64 = 0;
GDRelativePointer__sv_DEFAULT_TOUCH_SPEED: i64 = 0;
GDRelativePointer__sget_DEFAULT_TOUCH_SPEED :: proc() -> i64 { return jd(2.0); }
GDRelativePointer__sset_DEFAULT_TOUCH_SPEED :: proc(v: i64) -> i64 { if GDRelativePointer__sinit != 1 { GDRelativePointer__clinit(); if jexc != 0 { return 0; } } GDRelativePointer__sv_DEFAULT_TOUCH_SPEED = v; return v; }
GDRelativePointer__clinit :: proc() -> i64 {
    if GDRelativePointer__sinit != 0 { return jr_classInitAgain(GDRelativePointer__sinit, "org.allbinary.game.canvas.GDRelativePointer"); }
    GDRelativePointer__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    GDRelativePointer__sv_DEFAULT_TOUCH_SPEED = jd(2.0);
    jr_tpop(jfm);
    if jexc != 0 { GDRelativePointer__sinit = 2; }
    return 0;
}
GDRelativePointer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRelativePointer__uset_touchSpeed(this, GDRelativePointer__sget_DEFAULT_TOUCH_SPEED());
    jr_tpop(jfm);
    return 0;
}
GDRelativePointer__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRelativePointer__initFields(this);
}
GDRelativePointer__new_0 :: proc() -> i64 {
    if GDRelativePointer__sinit != 1 { GDRelativePointer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRelativePointer, jsize_GDRelativePointer);
    GDRelativePointer__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRelativePointer__m_active_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDRelativePointer__uget_active(this), jfm); }
    return 0;
}
GDRelativePointer__m_request_2 :: proc(this: i64, p_mouseX: i64, p_mouseY: i64) -> i64 {
    l_mouseX: i64 = p_mouseX;
    l_mouseY: i64 = p_mouseY;
    jfm := jr_enter();
        if jr_tv(jt(GDRelativePointer__uget_active(this)), jfm) {
            { return 0; }
        }
        GDRelativePointer__uset_active(this, 1);
        jr_tpop(jfm);
        GDRelativePointer__uset_releaseWithContact(this, GDRelativePointer__uget_contact(this));
        jr_tpop(jfm);
        if jr_tv(jt(jnot(GDRelativePointer__uget_contact(this))), jfm) {
            GDRelativePointer__uset_x(this, l_mouseX);
            jr_tpop(jfm);
            GDRelativePointer__uset_y(this, l_mouseY);
            jr_tpop(jfm);
        }
        GDRelativePointer__uset_sampled(this, 1);
        jr_tpop(jfm);
        GDRelativePointer__uset_dx(this, jd(0.0));
        jr_tpop(jfm);
        GDRelativePointer__uset_dy(this, jd(0.0));
        jr_tpop(jfm);
    return 0;
}
GDRelativePointer__m_exit_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDRelativePointer__uset_active(this, 0);
        jr_tpop(jfm);
        GDRelativePointer__uset_releaseWithContact(this, 0);
        jr_tpop(jfm);
        GDRelativePointer__uset_dx(this, jd(0.0));
        jr_tpop(jfm);
        GDRelativePointer__uset_dy(this, jd(0.0));
        jr_tpop(jfm);
    return 0;
}
GDRelativePointer__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_exit_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRelativePointer__uset_contact(this, 0);
        jr_tpop(jfm);
        GDRelativePointer__uset_sampled(this, 0);
        jr_tpop(jfm);
        GDRelativePointer__uset_touchSpeed(this, GDRelativePointer__sget_DEFAULT_TOUCH_SPEED());
        jr_tpop(jfm);
    return 0;
}
GDRelativePointer__m_pressed_2 :: proc(this: i64, p_id: i64, p_point: i64) -> i64 {
    l_id: i64 = p_id;
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(GDRelativePointer__uget_contact(this)) && jt(jb(GDRelativePointer__uget_contactId(this) != l_id)))), jfm) {
            { return 0; }
        }
        GDRelativePointer__uset_contact(this, 1);
        jr_tpop(jfm);
        GDRelativePointer__uset_contactId(this, l_id);
        jr_tpop(jfm);
        GDRelativePointer__uset_x(this, (jx(jm_getX_0(l_point)) or_break jbody));
        jr_tpop(jfm);
        GDRelativePointer__uset_y(this, (jx(jm_getY_0(l_point)) or_break jbody));
        jr_tpop(jfm);
        GDRelativePointer__uset_sampled(this, 1);
        jr_tpop(jfm);
    }
    return 0;
}
GDRelativePointer__m_moved_3 :: proc(this: i64, p_id: i64, p_point: i64, p_ended: i64) -> i64 {
    l_id: i64 = p_id;
    l_point: i64 = p_point;
    l_ended: i64 = p_ended;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot(GDRelativePointer__uget_contact(this))) || jt(jb(l_id != GDRelativePointer__uget_contactId(this))))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(GDRelativePointer__uget_active(this)), jfm) {
            GDRelativePointer__uset_dx(this, jd(jf(GDRelativePointer__uget_dx(this)) + jf(jd(jf(jl2d((ji((jx(jm_getX_0(l_point)) or_break jbody) - GDRelativePointer__uget_x(this))))) * jf(GDRelativePointer__uget_touchSpeed(this))))));
            jr_tpop(jfm);
            GDRelativePointer__uset_dy(this, jd(jf(GDRelativePointer__uget_dy(this)) + jf(jd(jf(jl2d((ji((jx(jm_getY_0(l_point)) or_break jbody) - GDRelativePointer__uget_y(this))))) * jf(GDRelativePointer__uget_touchSpeed(this))))));
            jr_tpop(jfm);
        }
        GDRelativePointer__uset_x(this, (jx(jm_getX_0(l_point)) or_break jbody));
        jr_tpop(jfm);
        GDRelativePointer__uset_y(this, (jx(jm_getY_0(l_point)) or_break jbody));
        jr_tpop(jfm);
        GDRelativePointer__uset_sampled(this, 1);
        jr_tpop(jfm);
        if jr_tv(jt(l_ended), jfm) {
            GDRelativePointer__uset_contact(this, 0);
            jr_tpop(jfm);
            if jr_tv(jt(GDRelativePointer__uget_releaseWithContact(this)), jfm) {
                jm_exit_0(this);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDRelativePointer__m_hover_2 :: proc(this: i64, p_mouseX: i64, p_mouseY: i64) -> i64 {
    l_mouseX: i64 = p_mouseX;
    l_mouseY: i64 = p_mouseY;
    jfm := jr_enter();
        if jr_tv(jt(jb(jt(jb(jt(jnot(GDRelativePointer__uget_active(this))) || jt(GDRelativePointer__uget_contact(this)))) || jt(GDRelativePointer__uget_sampled(this)))), jfm) {
            { return 0; }
        }
        GDRelativePointer__uset_dx(this, jd(jf(GDRelativePointer__uget_dx(this)) + jf(jl2d(ji(l_mouseX - GDRelativePointer__uget_x(this))))));
        jr_tpop(jfm);
        GDRelativePointer__uset_dy(this, jd(jf(GDRelativePointer__uget_dy(this)) + jf(jl2d(ji(l_mouseY - GDRelativePointer__uget_y(this))))));
        jr_tpop(jfm);
        GDRelativePointer__uset_x(this, l_mouseX);
        jr_tpop(jfm);
        GDRelativePointer__uset_y(this, l_mouseY);
        jr_tpop(jfm);
        GDRelativePointer__uset_sampled(this, 1);
        jr_tpop(jfm);
    return 0;
}
GDRelativePointer__m_finishFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDRelativePointer__uset_sampled(this, 0);
        jr_tpop(jfm);
        GDRelativePointer__uset_dx(this, jd(0.0));
        jr_tpop(jfm);
        GDRelativePointer__uset_dy(this, jd(0.0));
        jr_tpop(jfm);
    return 0;
}

