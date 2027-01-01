// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDRoomCamera extends Object
// jfield GDRoomCamera active centerX centerY changed moving zooming
// jref GDRoomCamera active
GDRoomCamera__sinit: i64 = 0;
GDRoomCamera__clinit :: proc() -> i64 {
    if GDRoomCamera__sinit != 0 { return jr_classInitAgain(GDRoomCamera__sinit, "org.allbinary.game.canvas.GDRoomCamera"); }
    GDRoomCamera__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDRoomCamera__sinit = 2; }
    return 0;
}
GDRoomCamera__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDRoomCamera__uset_active(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDRoomCamera__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDRoomCamera__initFields(this);
}
GDRoomCamera__new_0 :: proc() -> i64 {
    if GDRoomCamera__sinit != 1 { GDRoomCamera__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDRoomCamera, jsize_GDRoomCamera);
    GDRoomCamera__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRoomCamera__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDRoomCamera__uget_active(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDRoomCamera__uset_changed(this, 0);
        jr_tpop(jfm);
        GDRoomCamera__uset_moving(this, 0);
        jr_tpop(jfm);
        GDRoomCamera__uset_zooming(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDRoomCamera__s_target_5 :: proc(p_position: i64, p_start: i64, p_size: i64, p_view: i64, p_margin: i64) -> i64 {
    if GDRoomCamera__sinit != 1 { GDRoomCamera__clinit(); if jexc != 0 { return 0; } }
    l_position: i64 = p_position;
    l_start: i64 = p_start;
    l_size: i64 = p_size;
    l_view: i64 = p_view;
    l_margin: i64 = p_margin;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(jd(jf(jl2d(l_size)) + jf(jd(jf(jd(2.0)) * jf(l_margin))))) <= jf(jl2d(l_view)))), jfm) {
            { return jr_tv(jd(jf(jl2d(l_start)) + jf(jd(jf(jl2d(l_size)) * jf(jd(0.5))))), jfm); }
        }
        { return jr_tv(jr_dmax(jd(jf(jd(jf(jl2d(l_start)) - jf(l_margin))) + jf(jd(jf(jl2d(l_view)) * jf(jd(0.5))))), jr_dmin(l_position, jd(jf(jd(jf(jl2d(ji(l_start + l_size))) + jf(l_margin))) - jf(jd(jf(jl2d(l_view)) * jf(jd(0.5))))))), jfm); }
    return 0;
}
GDRoomCamera__m_follow_10 :: proc(this: i64, p_state: i64, p_rooms: i64, p_trigger: i64, p_camera: i64, p_speed: i64, p_maxZoom: i64, p_minZoom: i64, p_margin: i64, p_width: i64, p_height: i64) -> i64 {
    l_state: i64 = p_state;
    l_rooms: i64 = p_rooms;
    l_trigger: i64 = p_trigger;
    l_camera: i64 = p_camera;
    l_speed: i64 = p_speed;
    l_maxZoom: i64 = p_maxZoom;
    l_minZoom: i64 = p_minZoom;
    l_margin: i64 = p_margin;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        GDRoomCamera__uset_changed(this, 0);
        jr_tpop(jfm);
        GDRoomCamera__uset_moving(this, 0);
        jr_tpop(jfm);
        GDRoomCamera__uset_zooming(this, 0);
        jr_tpop(jfm);
        l_x: i64 = jm_CenterX_0(l_trigger);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_CenterY_0(l_trigger);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own(l_rooms); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_room: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_room);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)) || jt(jb(l_x < (jx(jm_X_0(l_room)) or_break jbody))))) || jt(jb(l_x >= ji(jm_X_0(l_room) + (jx(jgetf_width(l_room)) or_break jbody)))))) || jt(jb(l_y < (jx(jm_Y_0(l_room)) or_break jbody))))) || jt(jb(l_y >= ji(jm_Y_0(l_room) + (jx(jgetf_height(l_room)) or_break jbody)))))), jfm) {
                { continue; }
            }
            if jr_tv(jt((jx(jm_isEmpty_0(GDRoomCamera__uget_active(this))) or_break jbody)), jfm) {
                GDRoomCamera__uset_centerX(this, jd(jf((jx(jl2d(jm_cameraLeft_1(l_state, l_camera))) or_break jbody)) + jf(jd(jf(jl2d(l_width)) * jf(jd(0.5))))));
                jr_tpop(jfm);
                GDRoomCamera__uset_centerY(this, jd(jf((jx(jl2d(jm_cameraTop_1(l_state, l_camera))) or_break jbody)) + jf(jd(jf(jl2d(l_height)) * jf(jd(0.5))))));
                jr_tpop(jfm);
            } else if jr_tv(jt(jb((jx(jm_get_1(GDRoomCamera__uget_active(this), 0)) or_break jbody) != l_layer)), jfm) {
                GDRoomCamera__uset_changed(this, 1);
                jr_tpop(jfm);
            }
            jm_clear_0(GDRoomCamera__uget_active(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDRoomCamera__uget_active(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_goalX: i64 = GDRoomCamera__s_target_5(jl2d(l_x), jm_X_0(l_room), (jx(jgetf_width(l_room)) or_break jbody), l_width, l_margin);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_goalY: i64 = GDRoomCamera__s_target_5(jl2d(l_y), jm_Y_0(l_room), (jx(jgetf_height(l_room)) or_break jbody), l_height, l_margin);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_fit: i64 = jr_dmin(jd(jf(jl2d(l_width)) / jf((jd(jf(jl2d(jgetf_width(l_room))) + jf(jd(jf(jd(2.0)) * jf(l_margin))))))), jd(jf(jl2d(l_height)) / jf((jd(jf(jl2d(jgetf_height(l_room))) + jf(jd(jf(jd(2.0)) * jf(l_margin))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_goalZoom: i64 = jr_dmax(l_minZoom, jr_dmin((l_maxZoom if jt(jb(jf(l_maxZoom) > jf(jd(0.0)))) else jd(1.0)), l_fit));
            jr_tpop(jfm);
            l_ratio: i64 = (l_speed if jt(jb(jf(l_speed) > jf(jd(0.0)))) else jd(0.1));
            jr_tpop(jfm);
            l_zoom: i64 = jm_cameraZoom_1(l_state, l_camera);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_nextZoom: i64 = jd(jf(Math__s_ceil_1(jd(jf((jd(jf(l_zoom) + jf(jd(jf((jd(jf(l_goalZoom) - jf(l_zoom)))) * jf(l_ratio)))))) * jf(jd(1000.0))))) / jf(jd(1000.0)));
            jr_tpop(jfm);
            l_nextX: i64 = jd(jf(Math__s_ceil_1(jd(jf((jd(jf(GDRoomCamera__uget_centerX(this)) + jf(jd(jf((jd(jf(l_goalX) - jf(GDRoomCamera__uget_centerX(this))))) * jf(l_ratio)))))) * jf(jd(100.0))))) / jf(jd(100.0)));
            jr_tpop(jfm);
            l_nextY: i64 = jd(jf(Math__s_ceil_1(jd(jf((jd(jf(GDRoomCamera__uget_centerY(this)) + jf(jd(jf((jd(jf(l_goalY) - jf(GDRoomCamera__uget_centerY(this))))) * jf(l_ratio)))))) * jf(jd(100.0))))) / jf(jd(100.0)));
            jr_tpop(jfm);
            GDRoomCamera__uset_moving(this, jb(jt(jb(jf(l_nextX) != jf(GDRoomCamera__uget_centerX(this)))) || jt(jb(jf(l_nextY) != jf(GDRoomCamera__uget_centerY(this))))));
            jr_tpop(jfm);
            GDRoomCamera__uset_zooming(this, jb(jf(l_nextZoom) != jf(l_zoom)));
            jr_tpop(jfm);
            GDRoomCamera__uset_centerX(this, l_nextX);
            jr_tpop(jfm);
            GDRoomCamera__uset_centerY(this, l_nextY);
            jr_tpop(jfm);
            jm_easeView_5(l_state, l_camera, jd(jf(l_nextX) - jf(jd(jf(jl2d(l_width)) * jf(jd(0.5))))), jd(jf(l_nextY) - jf(jd(jf(jl2d(l_height)) * jf(jd(0.5))))), l_nextZoom, jd(1.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}

