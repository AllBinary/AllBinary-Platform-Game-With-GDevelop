// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer

// jclass GDTopDownMotion extends Object
// jfield GDTopDownMotion motions bounds
// jref GDTopDownMotion motions bounds
// jprivate GDTopDownMotion motion_1
// jprivate GDTopDownMotion pushOut_3
// jprivate GDTopDownMotion separateRectangle_6
// jprivate GDTopDownMotion resolveOverlap_6
GDTopDownMotion__sinit: i64 = 0;
GDTopDownMotion__clinit :: proc() -> i64 {
    if GDTopDownMotion__sinit != 0 { return jr_classInitAgain(GDTopDownMotion__sinit, "org.allbinary.game.canvas.GDTopDownMotion"); }
    GDTopDownMotion__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTopDownMotion__sinit = 2; }
    return 0;
}
GDTopDownMotion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDTopDownMotion__uset_motions(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDTopDownMotion__uset_bounds(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDTopDownMotion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDTopDownMotion__initFields(this);
}
GDTopDownMotion__new_0 :: proc() -> i64 {
    if GDTopDownMotion__sinit != 1 { GDTopDownMotion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTopDownMotion, jsize_GDTopDownMotion);
    GDTopDownMotion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDTopDownMotion__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDTopDownMotion__uget_motions(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDTopDownMotion__uget_bounds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDTopDownMotion__m_grid_4 :: proc(this: i64, p_layer: i64, p_cellSize: i64, p_offsetX: i64, p_offsetY: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_cellSize: i64 = p_cellSize;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    jfm := jr_enter();
        l_motion: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_cellSize(l_motion, l_cellSize);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_offsetX(l_motion, l_offsetX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_offsetY(l_motion, l_offsetY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDTopDownMotion__m_usesGrid_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDTopDownMotion__uget_motions(this), l_layer)) or_break jbody)) && jt(jb(jgetf_cellSize(jm_get_1(GDTopDownMotion__uget_motions(this), l_layer)) > 0))), jfm); }
    }
    return 0;
}
GDTopDownMotion__m_velocity_2 :: proc(this: i64, p_layer: i64, p_horizontal: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
        l_motion: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jgetf_vx(l_motion) if jt(l_horizontal) else jgetf_vy(l_motion)), jfm); }
    return 0;
}
GDTopDownMotion__m_angle_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_movementAngle(jm_motion_1(this, l_layer)), jfm); }
    return 0;
}
GDTopDownMotion__s_stoppingCell_5 :: proc(p_position: i64, p_speed: i64, p_deceleration: i64, p_cellSize: i64, p_offset: i64) -> i64 {
    if GDTopDownMotion__sinit != 1 { GDTopDownMotion__clinit(); if jexc != 0 { return 0; } }
    l_position: i64 = p_position;
    l_speed: i64 = p_speed;
    l_deceleration: i64 = p_deceleration;
    l_cellSize: i64 = p_cellSize;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
        l_distance: i64 = (jd(jf(jd(jf(l_speed) * jf(jr_dabs(l_speed)))) / jf((jd(jf(jd(2.0)) * jf(l_deceleration))))) if jt(jb(jf(l_deceleration) > jf(jd(0.0)))) else jd(0.0));
        jr_tpop(jfm);
        l_index: i64 = jd(jf((jd(jf(jl2d(ji(l_position - l_offset))) + jf(l_distance)))) / jf(jl2d(l_cellSize)));
        jr_tpop(jfm);
        { return jr_tv(ji(l_offset + ji(l_cellSize * jr_d2i(((Math__s_floor_1(l_index) if jt(jb(jf(l_speed) < jf(jd(0.0)))) else Math__s_ceil_1(l_index)))))), jfm); }
    return 0;
}
GDTopDownMotion__s_arrivalVelocity_4 :: proc(p_distance: i64, p_limit: i64, p_deceleration: i64, p_dt: i64) -> i64 {
    if GDTopDownMotion__sinit != 1 { GDTopDownMotion__clinit(); if jexc != 0 { return 0; } }
    l_distance: i64 = p_distance;
    l_limit: i64 = p_limit;
    l_deceleration: i64 = p_deceleration;
    l_dt: i64 = p_dt;
    jfm := jr_enter();
        if jr_tv(jt(jb(jf(l_dt) <= jf(jd(0.0)))), jfm) {
            { return jd(0.0); }
        }
        l_speed: i64 = (jr_dmin(l_limit, Math__s_sqrt_1(jd(jf(jd(jf(jd(2.0)) * jf(l_deceleration))) * jf(jl2d(jr_iabs(l_distance)))))) if jt(jb(jf(l_deceleration) > jf(jd(0.0)))) else l_limit);
        jr_tpop(jfm);
        { return jr_tv(Math__s_copySign_2(jr_dmin(l_speed, jd(jf(jl2d(jr_iabs(l_distance))) / jf(l_dt))), jl2d(l_distance)), jfm); }
    return 0;
}
GDTopDownMotion__m_animateDirection_4 :: proc(this: i64, p_layer: i64, p_prefix: i64, p_directions: i64, p_offset: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_prefix: i64 = p_prefix;
    l_directions: i64 = p_directions;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_directions < 1)) || jt(jnot((jx(jm_moving_1(this, l_layer)) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_degrees: i64 = jd(jf(Math__s_toDegrees_1(Math__s_atan2_2(jgetf_vy(l_body), jgetf_vx(l_body)))) - jf(l_offset));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_heading: i64 = Math__s_floorMod_2(ji(Math__s_round_1(jd(jf(jd(jf(l_degrees) * jf(jl2d(l_directions)))) / jf(jd(360.0))))), l_directions);
        jr_tpop(jfm);
        l_animation: i64 = jr_own(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_strOfLong(l_heading)))); defer jr_ldrop(&l_animation);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_setAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), l_animation)) or_break jbody)), jfm) {
            jm_resetAnimation_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_active_3 :: proc(this: i64, p_layer: i64, p_state: i64, p_behavior: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_behavior: i64 = p_behavior;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_enabled_2(l_state, l_layer, l_behavior)) or_break jbody)), jfm) {
            { return 1; }
        }
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_controls(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vx(l_body, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_vy(l_body, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_remainderX(l_body, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_remainderY(l_body, jd(0.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_brakingX(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_brakingY(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0((jx(jgetf_barriers(l_body)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_usePixelIsometry_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        jsetf_pixelIsometric((jx(jm_motion_1(this, l_layer)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_needsBounds_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_isEmpty_0(GDTopDownMotion__uget_bounds(this)), jfm); }
    return 0;
}
GDTopDownMotion__m_registerBounds_5 :: proc(this: i64, p_name: i64, p_animation: i64, p_originX: i64, p_originY: i64, p_polygons: i64) -> i64 {
    l_name: i64 = p_name;
    l_animation: i64 = p_animation;
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    l_polygons: i64 = p_polygons;
    jfm := jr_enter();
    jbody: {
        l_rectangles: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_1 := jr_own(l_polygons); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_points: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_points); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jb((jx(jr_alen(l_points)) or_break jbody) < 6)), jfm) {
                { continue; }
            }
            l_left: i64 = jr_aget(l_points, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = l_left;
            l_top: i64 = jr_aget(l_points, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_bottom: i64 = l_top;
            if true {
                l_i: i64 = 2; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_i = ji(l_i + 2); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_points)) or_break jbody))), jfm) { break; }
                l_left = jr_dmin(l_left, jr_aget(l_points, l_i));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_right = jr_dmax(l_right, jr_aget(l_points, l_i));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_top = jr_dmin(l_top, jr_aget(l_points, ji(l_i + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_bottom = jr_dmax(l_bottom, jr_aget(l_points, ji(l_i + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jr_tv(jt(jb(jt(jb(jf(l_right) > jf(l_left))) && jt(jb(jf(l_bottom) > jf(l_top))))), jfm) {
                jm_add_1(l_rectangles, jr_arrayOf([]i64{jr_d2i(Math__s_floor_1(jd(jf(l_left) - jf(l_originX)))), jr_d2i(Math__s_floor_1(jd(jf(l_top) - jf(l_originY)))), jr_d2i(Math__s_ceil_1(jd(jf(l_right) - jf(l_originX)))), jr_d2i(Math__s_ceil_1(jd(jf(l_bottom) - jf(l_originY))))}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        jm_put_2(GDTopDownMotion__uget_bounds(this), jr_concat(jr_concat(l_name, jr_str("/")), jr_strOfLong(l_animation)), (jx(jm_toArray_1(l_rectangles, jr_newArrayR(0))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_motion_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDTopDownMotion__uget_motions(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDTopDownMotion__uget_motions(this), l_layer, (jx(Motion__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDTopDownMotion__uget_motions(this), l_layer), jfm); }
    }
    return 0;
}
GDTopDownMotion__m_movingAround_3 :: proc(this: i64, p_layer: i64, p_center: i64, p_tolerance: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_center: i64 = p_center;
    l_tolerance: i64 = p_tolerance;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_moving_1(this, l_layer)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_delta: i64 = jd(jf(Math__s_toDegrees_1(Math__s_atan2_2(jgetf_vy(l_body), jgetf_vx(l_body)))) - jf(l_center));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jf(jr_dabs(Math__s_IEEEremainder_2(l_delta, jd(360.0)))) <= jf(l_tolerance)), jfm); }
    }
    return 0;
}
GDTopDownMotion__m_moving_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_get_1(GDTopDownMotion__uget_motions(this), l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(l_body != 0)) && jt((jb(jt(jb(jf(jgetf_vx(l_body)) != jf(jd(0.0)))) || jt(jb(jf(jgetf_vy(l_body)) != jf(jd(0.0)))))))), jfm); }
    return 0;
}
GDTopDownMotion__m_remappedControls_7 :: proc(this: i64, p_layer: i64, p_state: i64, p_behavior: i64, p_up: i64, p_left: i64, p_down: i64, p_right: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_behavior: i64 = p_behavior;
    l_up: i64 = p_up;
    l_left: i64 = p_left;
    l_down: i64 = p_down;
    l_right: i64 = p_right;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_enabled_2(l_state, l_layer, l_behavior)) or_break jbody))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_up)) or_break jbody))) && jt((jx(jm_held_1(l_state, l_up)) or_break jbody)))), jfm) {
            jm_control_2(this, l_layer, jr_str("Up"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_left)) or_break jbody))) && jt((jx(jm_held_1(l_state, l_left)) or_break jbody)))), jfm) {
            jm_control_2(this, l_layer, jr_str("Left"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_down)) or_break jbody))) && jt((jx(jm_held_1(l_state, l_down)) or_break jbody)))), jfm) {
            jm_control_2(this, l_layer, jr_str("Down"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_right)) or_break jbody))) && jt((jx(jm_held_1(l_state, l_right)) or_break jbody)))), jfm) {
            jm_control_2(this, l_layer, jr_str("Right"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_control_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Left"), l_name)) or_break jbody)), jfm) {
            jsetf_controls(l_body, (jgetf_controls(l_body) | 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Right"), l_name)) or_break jbody)), jfm) {
            jsetf_controls(l_body, (jgetf_controls(l_body) | 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Up"), l_name)) or_break jbody)), jfm) {
            jsetf_controls(l_body, (jgetf_controls(l_body) | 4));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Down"), l_name)) or_break jbody)), jfm) {
            jsetf_controls(l_body, (jgetf_controls(l_body) | 8));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_useNavigationCollision_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        jsetf_navigationCollision((jx(jm_motion_1(this, l_layer)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_separate_2 :: proc(this: i64, p_layer: i64, p_obstacle: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_obstacle: i64 = p_obstacle;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_contains_1((jx(jgetf_barriers(l_body)) or_break jbody), l_obstacle)) or_break jbody))), jfm) {
            jm_add_1((jx(jgetf_barriers(l_body)) or_break jbody), l_obstacle);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_pushOut_3(this, l_layer, l_obstacle, l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_pushOut_3 :: proc(this: i64, p_layer: i64, p_obstacle: i64, p_body: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_obstacle: i64 = p_obstacle;
    l_body: i64 = p_body;
    jfm := jr_enter();
    jbody: {
        l_surfaces: i64 = jr_own(jgetf_tileSurfaces(l_obstacle)); defer jr_ldrop(&l_surfaces);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_surfaces != (jx(GDGameLayer__sget_NO_TILE_SURFACES()) or_break jbody))), jfm) {
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 4); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jr_alen(l_surfaces)) or_break jbody))), jfm) { break; }
                jm_separateRectangle_6(this, l_layer, l_body, ji(jm_getXP_0(l_obstacle) + (jx(jr_aget(l_surfaces, l_i)) or_break jbody)), ji(jm_getYP_0(l_obstacle) + (jx(jr_aget(l_surfaces, ji(l_i + 1))) or_break jbody)), ji(jm_getXP_0(l_obstacle) + (jx(jr_aget(l_surfaces, ji(l_i + 2))) or_break jbody)), ji(jm_getYP_0(l_obstacle) + (jx(jr_aget(l_surfaces, ji(l_i + 3))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            { return 0; }
        }
        l_key: i64 = jr_own(jr_concat(jr_concat(jgetf_name(jgetf_gdObject(l_obstacle)), jr_str("/")), jr_strOfLong(jgetf_animation(jgetf_gdObject(l_obstacle))))); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_containsKey_1(GDTopDownMotion__uget_bounds(this), l_key)) or_break jbody)), jfm) {
            if true {
                jiterable_4 := jr_own((jx(jm_get_1(GDTopDownMotion__uget_bounds(this), l_key)) or_break jbody)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jindex_4: i64 = 0;
                for jindex_4 < jr_alen(jiterable_4) {
                    l_rectangle: i64 = jr_own(jr_aget(jiterable_4, jindex_4)); defer jr_ldrop(&l_rectangle); jr_tpop(jfm);
                    jindex_4 += 1;
                jm_separateRectangle_6(this, l_layer, l_body, ji(jm_getXP_0(l_obstacle) + (jx(jr_aget(l_rectangle, 0)) or_break jbody)), ji(jm_getYP_0(l_obstacle) + (jx(jr_aget(l_rectangle, 1)) or_break jbody)), ji(jm_getXP_0(l_obstacle) + (jx(jr_aget(l_rectangle, 2)) or_break jbody)), ji(jm_getYP_0(l_obstacle) + (jx(jr_aget(l_rectangle, 3)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        } else {
            jm_separateRectangle_6(this, l_layer, l_body, (jx(jm_getXP_0(l_obstacle)) or_break jbody), (jx(jm_getYP_0(l_obstacle)) or_break jbody), ji(jm_getXP_0(l_obstacle) + (jx(jgetf_width(jgetf_gdObject(l_obstacle))) or_break jbody)), ji(jm_getYP_0(l_obstacle) + (jx(jgetf_height(jgetf_gdObject(l_obstacle))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_separateRectangle_6 :: proc(this: i64, p_layer: i64, p_body: i64, p_minX: i64, p_minY: i64, p_maxX: i64, p_maxY: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_body: i64 = p_body;
    l_minX: i64 = p_minX;
    l_minY: i64 = p_minY;
    l_maxX: i64 = p_maxX;
    l_maxY: i64 = p_maxY;
    jfm := jr_enter();
    jbody: {
        l_x: i64 = jm_getXP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_getYP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_key: i64 = jr_own(jr_concat(jr_concat(jgetf_name(jgetf_gdObject(l_layer)), jr_str("/")), jr_strOfLong(jgetf_animation(jgetf_gdObject(l_layer))))); defer jr_ldrop(&l_key);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_shapes: i64 = jr_own(jm_get_1(GDTopDownMotion__uget_bounds(this), l_key)); defer jr_ldrop(&l_shapes);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_shapes != 0)), jfm) {
            if true {
                jiterable_5 := jr_own(l_shapes); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
                jindex_5: i64 = 0;
                for jindex_5 < jr_alen(jiterable_5) {
                    l_shape: i64 = jr_own(jr_aget(jiterable_5, jindex_5)); defer jr_ldrop(&l_shape); jr_tpop(jfm);
                    jindex_5 += 1;
                jm_resolveOverlap_6(this, l_layer, l_body, ji(ji(jm_getXP_0(l_layer) + (jx(jr_aget(l_shape, 2)) or_break jbody)) - l_minX), ji(ji(l_maxX - jm_getXP_0(l_layer)) - (jx(jr_aget(l_shape, 0)) or_break jbody)), ji(ji(jm_getYP_0(l_layer) + (jx(jr_aget(l_shape, 3)) or_break jbody)) - l_minY), ji(ji(l_maxY - jm_getYP_0(l_layer)) - (jx(jr_aget(l_shape, 1)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
            if jexc != 0 { return 0; }
        } else {
            jm_resolveOverlap_6(this, l_layer, l_body, ji(ji(l_x + jgetf_width(jgetf_gdObject(l_layer))) - l_minX), ji(l_maxX - l_x), ji(ji(l_y + (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody)) - l_minY), ji(l_maxY - l_y));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_resolveOverlap_6 :: proc(this: i64, p_layer: i64, p_body: i64, p_left: i64, p_right: i64, p_top: i64, p_bottom: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_body: i64 = jr_own(p_body); defer jr_ldrop(&l_body);
    l_left: i64 = p_left;
    l_right: i64 = p_right;
    l_top: i64 = p_top;
    l_bottom: i64 = p_bottom;
    jfm := jr_enter();
    jbody: {
        l_x: i64 = jm_getXP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_getYP_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_left <= 0)) || jt(jb(l_right <= 0)))) || jt(jb(l_top <= 0)))) || jt(jb(l_bottom <= 0)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jr_lmin(l_left, l_right) < jr_lmin(l_top, l_bottom))), jfm) {
            jm_setPosition_3(l_layer, ji(l_x + ((ji(0 - l_left) if jt(jb(l_left < l_right)) else l_right))), l_y, (jx(jm_getZP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vx(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderX(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_setPosition_3(l_layer, l_x, ji(l_y + ((ji(0 - l_top) if jt(jb(l_top < l_bottom)) else l_bottom))), (jx(jm_getZP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_updateGDObject_1(l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_ignoreDefaultControls_2 :: proc(this: i64, p_layer: i64, p_ignore: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_ignore: i64 = p_ignore;
    jfm := jr_enter();
    jbody: {
        jsetf_defaultControls((jx(jm_motion_1(this, l_layer)) or_break jbody), (0 if jt(l_ignore) else 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDTopDownMotion__m_setting_3 :: proc(this: i64, p_layer: i64, p_speed: i64, p_initial: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_speed: i64 = p_speed;
    l_initial: i64 = p_initial;
    jfm := jr_enter();
        l_motion: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_motion);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_setting: i64 = (jgetf_speedSetting(l_motion) if jt(l_speed) else jgetf_decelerationSetting(l_motion));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((l_initial if jt(jb(jf(l_setting) < jf(jd(0.0)))) else l_setting), jfm); }
    return 0;
}
GDTopDownMotion__m_configure_3 :: proc(this: i64, p_layer: i64, p_speed: i64, p_value: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_speed: i64 = p_speed;
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(l_speed), jfm) {
            jsetf_speedSetting((jx(jm_motion_1(this, l_layer)) or_break jbody), jr_dmax(jd(0.0), l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_decelerationSetting((jx(jm_motion_1(this, l_layer)) or_break jbody), jr_dmax(jd(0.0), l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDTopDownMotion__m_step_12 :: proc(this: i64, p_layer: i64, p_state: i64, p_elapsed: i64, p_initialControls: i64, p_diagonals: i64, p_defaultSpeed: i64, p_acceleration: i64, p_defaultDeceleration: i64, p_rotate: i64, p_turnRate: i64, p_offset: i64, p_movementOffset: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_elapsed: i64 = p_elapsed;
    l_initialControls: i64 = p_initialControls;
    l_diagonals: i64 = p_diagonals;
    l_defaultSpeed: i64 = p_defaultSpeed;
    l_acceleration: i64 = p_acceleration;
    l_defaultDeceleration: i64 = p_defaultDeceleration;
    l_rotate: i64 = p_rotate;
    l_turnRate: i64 = p_turnRate;
    l_offset: i64 = p_offset;
    l_movementOffset: i64 = p_movementOffset;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_motion_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = (l_defaultSpeed if jt(jb(jf(jgetf_speedSetting(l_body)) < jf(jd(0.0)))) else jgetf_speedSetting(l_body));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_defaults: i64 = (l_initialControls if jt(jb(jgetf_defaultControls(l_body) < 0)) else jb(jgetf_defaultControls(l_body) == 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_deceleration: i64 = (l_defaultDeceleration if jt(jb(jf(jgetf_decelerationSetting(l_body)) < jf(jd(0.0)))) else jgetf_decelerationSetting(l_body));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dt: i64 = jd(jf(jl2d(jr_lmax(0, l_elapsed))) * jf(jd(0.001)));
        jr_tpop(jfm);
        l_keys: i64 = jgetf_controls(l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_controls(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = ji(((1 if jt(jb(jt(jb(((l_keys & 2)) != 0)) || jt(jb(jt(l_defaults) && jt((jx(jm_held_1(l_state, jr_str("Right"))) or_break jbody)))))) else 0)) - ((1 if jt(jb(jt(jb(((l_keys & 1)) != 0)) || jt(jb(jt(l_defaults) && jt(jm_held_1(l_state, jr_str("Left"))))))) else 0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = (0 if jt(jb(jt(jnot(l_diagonals)) && jt(jb(l_x != 0)))) else ji(((1 if jt(jb(jt(jb(((l_keys & 8)) != 0)) || jt(jb(jt(l_defaults) && jt((jx(jm_held_1(l_state, jr_str("Down"))) or_break jbody)))))) else 0)) - ((1 if jt(jb(jt(jb(((l_keys & 4)) != 0)) || jt(jb(jt(l_defaults) && jt(jm_held_1(l_state, jr_str("Up"))))))) else 0))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_grid: i64 = jb(jt(jb(jgetf_cellSize(l_body) > 0)) && jt(jb(jf(l_movementOffset) == jf(jd(0.0)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_brakeX: i64 = jb(jt(jb(jt(l_grid) && jt(jb(l_x == 0)))) && jt(jb(jf(jr_dabs(jgetf_vx(l_body))) > jf(jd(0.00001)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_brakeY: i64 = jb(jt(jb(jt(l_grid) && jt(jb(l_y == 0)))) && jt(jb(jf(jr_dabs(jgetf_vy(l_body))) > jf(jd(0.00001)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(l_brakeX) && jt(jnot((jx(jgetf_brakingX(l_body)) or_break jbody))))), jfm) {
            jsetf_targetX(l_body, (jx(GDTopDownMotion__s_stoppingCell_5(jm_getXP_0(l_layer), jgetf_vx(l_body), l_deceleration, jgetf_cellSize(l_body), (jx(jgetf_offsetX(l_body)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(l_brakeY) && jt(jnot((jx(jgetf_brakingY(l_body)) or_break jbody))))), jfm) {
            jsetf_targetY(l_body, (jx(GDTopDownMotion__s_stoppingCell_5(jm_getYP_0(l_layer), jgetf_vy(l_body), l_deceleration, jgetf_cellSize(l_body), (jx(jgetf_offsetY(l_body)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_brakingX(l_body, l_brakeX);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_brakingY(l_body, l_brakeY);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_active: i64 = jb(jt(jb(l_x != 0)) || jt(jb(l_y != 0)));
        jr_tpop(jfm);
        l_heading: i64 = jd(jf(Math__s_atan2_2(jl2d(l_y), jl2d(l_x))) + jf(Math__s_toRadians_1(l_movementOffset)));
        jr_tpop(jfm);
        l_goalX: i64 = (jd(jf(l_speed) * jf(Math__s_cos_1(l_heading))) if jt(l_active) else jd(0.0));
        jr_tpop(jfm);
        l_goalY: i64 = (jd(jf(l_speed) * jf(Math__s_sin_1(l_heading))) if jt(l_active) else jd(0.0));
        jr_tpop(jfm);
        l_difference: i64 = Math__s_hypot_2(jd(jf(l_goalX) - jf(jgetf_vx(l_body))), jd(jf(l_goalY) - jf(jgetf_vy(l_body))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_limit: i64 = jd(jf(l_dt) * jf(((l_acceleration if jt(l_active) else l_deceleration))));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jf(l_difference) <= jf(l_limit))), jfm) {
            jsetf_vx(l_body, l_goalX);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, l_goalY);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_vx(l_body, jd(jf(jgetf_vx(l_body)) + jf(jd(jf(jd(jf((jd(jf(l_goalX) - jf((jx(jgetf_vx(l_body)) or_break jbody))))) * jf(l_limit))) / jf(l_difference)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jd(jf(jgetf_vy(l_body)) + jf(jd(jf(jd(jf((jd(jf(l_goalY) - jf((jx(jgetf_vy(l_body)) or_break jbody))))) * jf(l_limit))) / jf(l_difference)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(l_brakeX), jfm) {
            jsetf_vx(l_body, (jx(GDTopDownMotion__s_arrivalVelocity_4(ji((jx(jgetf_targetX(l_body)) or_break jbody) - (jx(jm_getXP_0(l_layer)) or_break jbody)), l_speed, l_deceleration, l_dt)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot(l_diagonals)), jfm) {
                jsetf_vy(l_body, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(l_brakeY), jfm) {
            jsetf_vy(l_body, (jx(GDTopDownMotion__s_arrivalVelocity_4(ji((jx(jgetf_targetY(l_body)) or_break jbody) - (jx(jm_getYP_0(l_layer)) or_break jbody)), l_speed, l_deceleration, l_dt)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot(l_diagonals)), jfm) {
                jsetf_vx(l_body, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jnot((jx(jm_moving_1(this, l_layer)) or_break jbody))), jfm) {
            jm_clear_0((jx(jgetf_barriers(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        jsetf_movementAngle(l_body, Math__s_toDegrees_1(Math__s_atan2_2(jgetf_vy(l_body), (jx(jgetf_vx(l_body)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_pixelIsometric(l_body)) or_break jbody)), jfm) {
            l_projected: i64 = jd(jf(Math__s_sqrt_1(jd(0.5))) * jf(l_dt));
            jr_tpop(jfm);
            jsetf_remainderX(l_body, jd(jf(jgetf_remainderX(l_body)) + jf(jd(jf((jd(jf(jgetf_vx(l_body)) - jf((jx(jgetf_vy(l_body)) or_break jbody))))) * jf(l_projected)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(jf(jgetf_remainderY(l_body)) + jf(jd(jf(jd(jf((jd(jf(jgetf_vx(l_body)) + jf((jx(jgetf_vy(l_body)) or_break jbody))))) * jf(l_projected))) * jf(jd(0.5))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_remainderX(l_body, jd(jf(jgetf_remainderX(l_body)) + jf(jd(jf((jx(jgetf_vx(l_body)) or_break jbody)) * jf(l_dt)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(jf(jgetf_remainderY(l_body)) + jf(jd(jf((jx(jgetf_vy(l_body)) or_break jbody)) * jf(l_dt)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_dx: i64 = jr_d2i(jgetf_remainderX(l_body));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jr_d2i(jgetf_remainderY(l_body));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_remainderX(l_body, jd(jf(jgetf_remainderX(l_body)) - jf(jl2d(l_dx))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_remainderY(l_body, jd(jf(jgetf_remainderY(l_body)) - jf(jl2d(l_dy))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_rotate), jfm) {
            l_diff: i64 = Math__s_IEEEremainder_2(jd(jf(jd(jf(Math__s_toDegrees_1(Math__s_atan2_2(jgetf_vy(l_body), jgetf_vx(l_body)))) + jf(l_offset))) - jf(jl2d(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))), jd(360.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderAngle(l_body, jd(jf(jgetf_remainderAngle(l_body)) + jf(jr_dmax(jd(jf(jd(-jf(l_turnRate))) * jf(l_dt)), jr_dmin(l_diff, jd(jf(l_turnRate) * jf(l_dt)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_change: i64 = jr_d2i(jgetf_remainderAngle(l_body));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderAngle(l_body, jd(jf(jgetf_remainderAngle(l_body)) - jf(jl2d(l_change))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_change != 0)), jfm) {
                jm_setAngle_2(jgetf_gdObject(l_layer), jr_i16((ji((jx(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody) + l_change))), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt(jb(jt(l_brakeX) && jt(jb(ji(jm_getXP_0(l_layer) + l_dx) == (jx(jgetf_targetX(l_body)) or_break jbody))))), jfm) {
            jsetf_vx(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderX(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(l_brakeY) && jt(jb(ji(jm_getYP_0(l_layer) + l_dy) == (jx(jgetf_targetY(l_body)) or_break jbody))))), jfm) {
            jsetf_vy(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_nextX: i64 = ji(jm_getXP_0(l_layer) + l_dx);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_nextY: i64 = ji(jm_getYP_0(l_layer) + l_dy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jgetf_navigationCollision(l_body)) or_break jbody)) && jt(jnot((jx(jm_traversable_2((jx(jgetf_navigation(l_state)) or_break jbody), l_nextX, l_nextY)) or_break jbody))))), jfm) {
            if jr_tv(jt((jx(jm_traversable_2((jx(jgetf_navigation(l_state)) or_break jbody), l_nextX, (jx(jm_getYP_0(l_layer)) or_break jbody))) or_break jbody)), jfm) {
                l_nextY = jm_getYP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_traversable_2((jx(jgetf_navigation(l_state)) or_break jbody), (jx(jm_getXP_0(l_layer)) or_break jbody), l_nextY)) or_break jbody)), jfm) {
                l_nextX = jm_getXP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                l_nextX = jm_getXP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_nextY = jm_getYP_0(l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        jsetf_navigationCollision(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_layer, l_nextX, l_nextY, (jx(jm_getZP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_layer, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_6 := jr_own((jx(jgetf_barriers(l_body)) or_break jbody)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jiterator_6 := jr_own(jm_iterator_0(jiterable_6)); defer jr_ldrop(&jiterator_6); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_6), jfm) != 0 {
                l_barrier: i64 = jr_own(jm_next_0(jiterator_6)); defer jr_ldrop(&l_barrier); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_barrier)) or_break jbody))), jfm) {
                jm_pushOut_3(this, l_layer, l_barrier, l_body);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        jm_clear_0((jx(jgetf_barriers(l_body)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Motion extends Object
// jfield Motion vx vy remainderX remainderY remainderAngle movementAngle speedSetting decelerationSetting defaultControls controls cellSize offsetX offsetY brakingX brakingY pixelIsometric navigationCollision targetX targetY barriers
// jref Motion barriers
// jouter Motion GDTopDownMotion
Motion__sinit: i64 = 0;
Motion__clinit :: proc() -> i64 {
    if Motion__sinit != 0 { return jr_classInitAgain(Motion__sinit, "org.allbinary.game.canvas.GDTopDownMotion$Motion"); }
    Motion__sinit = 1;
    Object__clinit();
    if jexc != 0 { Motion__sinit = 2; }
    return 0;
}
Motion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Motion__uset_speedSetting(this, jl2d((-1)));
    jr_tpop(jfm);
    Motion__uset_decelerationSetting(this, jl2d((-1)));
    jr_tpop(jfm);
    Motion__uset_defaultControls(this, (-1));
    jr_tpop(jfm);
    Motion__uset_barriers(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
Motion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Motion__initFields(this);
}
Motion__new_0 :: proc() -> i64 {
    if Motion__sinit != 1 { Motion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Motion, jsize_Motion);
    Motion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

