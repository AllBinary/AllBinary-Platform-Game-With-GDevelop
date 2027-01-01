// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport java.util.ArrayList
// jimport java.util.Collections
// jimport java.util.PriorityQueue
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.util.BasicArrayList

// jclass GDPathMotion extends Object
// jfield GDPathMotion provider obstacles speedLimits grids routes navigationCells originX originY columns rows cellWidth cellHeight navigationObstacles
// jref GDPathMotion provider obstacles speedLimits grids routes navigationCells navigationObstacles
// jprivate GDPathMotion cellCost_6
// jprivate GDPathMotion cost_4
// jprivate GDPathMotion plan_8
GDPathMotion__sinit: i64 = 0;
GDPathMotion__sv_GRID: i64 = 0;
GDPathMotion__sget_GRID :: proc() -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPathMotion__sv_GRID); }
GDPathMotion__sset_GRID :: proc(v: i64) -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPathMotion__sv_GRID, v); return v; }
GDPathMotion__sv_factory: i64 = 0;
GDPathMotion__sget_factory :: proc() -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPathMotion__sv_factory); }
GDPathMotion__sset_factory :: proc(v: i64) -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPathMotion__sv_factory, v); return v; }
GDPathMotion__sv_EMPTY: i64 = 0;
GDPathMotion__sget_EMPTY :: proc() -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPathMotion__sv_EMPTY); }
GDPathMotion__sset_EMPTY :: proc(v: i64) -> i64 { if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPathMotion__sv_EMPTY, v); return v; }
GDPathMotion__sbody :: proc() -> i64 {
    jfm := jr_enter();
    jr_sset(&GDPathMotion__sv_GRID, GridNavigation__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDPathMotion__sv_factory, GridNavigationFactory__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    jr_sset(&GDPathMotion__sv_EMPTY, GDPathMotion__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPathMotion__clinit :: proc() -> i64 {
    if GDPathMotion__sinit != 0 { return jr_classInitAgain(GDPathMotion__sinit, "org.allbinary.game.canvas.GDPathMotion"); }
    GDPathMotion__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPathMotion__sinit = 2; return 0; }
    GDPathMotion__sbody();
    if jexc != 0 { GDPathMotion__sinit = 2; jr_classInitFailed(); }
    return 0;
}
GDPathMotion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPathMotion__uset_provider(this, GDPathMotion__sget_GRID());
    jr_tpop(jfm);
    GDPathMotion__uset_obstacles(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPathMotion__uset_speedLimits(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPathMotion__uset_grids(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPathMotion__uset_routes(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPathMotion__uset_navigationCells(this, jr_str(""));
    jr_tpop(jfm);
    GDPathMotion__uset_navigationObstacles(this, jr_str(""));
    jr_tpop(jfm);
    return 0;
}
GDPathMotion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPathMotion__initFields(this);
}
GDPathMotion__new_0 :: proc() -> i64 {
    if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPathMotion, jsize_GDPathMotion);
    GDPathMotion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPathMotion__s_registerNavigation_1 :: proc(p_factory: i64) -> i64 {
    if GDPathMotion__sinit != 1 { GDPathMotion__clinit(); if jexc != 0 { return 0; } }
    l_factory: i64 = p_factory;
    jfm := jr_enter();
        GDPathMotion__sset_factory(l_factory);
        jr_tpop(jfm);
    return 0;
}
GDPathMotion__m_movingAround_3 :: proc(this: i64, p_layer: i64, p_angle: i64, p_tolerance: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_angle: i64 = p_angle;
    l_tolerance: i64 = p_tolerance;
    jfm := jr_enter();
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(l_route != 0)) && jt(jb(jf(jgetf_speed(l_route)) > jf(jd(0.0)))))) && jt(jb(jf(jr_dabs(Math__s_IEEEremainder_2(jd(jf(jgetf_heading(l_route)) - jf(l_angle)), jd(360.0)))) <= jf(l_tolerance)))), jfm); }
    return 0;
}
GDPathMotion__m_speed_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jd(0.0) if jt(jb(l_route == 0)) else jgetf_speed(l_route)), jfm); }
    return 0;
}
GDPathMotion__m_found_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_route != 0)) && jt(jnot(jgetf_pending(l_route))))) && jt(jnot(jgetf_failedRefresh(l_route))))) && jt(jnot(jm_isEmpty_0((jx(jgetf_points(l_route)) or_break jbody))))), jfm); }
    }
    return 0;
}
GDPathMotion__m_paint_4 :: proc(this: i64, p_layer: i64, p_graphics: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_route == 0)) || jt((jx(jgetf_pending(l_route)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_previous: i64 = jm_getColor_0(l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setColor_1(l_graphics, 0x4a4a4a);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_startX: i64 = ji(l_x + jidiv(jgetf_width(jgetf_gdObject(l_layer)), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_startY: i64 = ji(l_y + jidiv(jgetf_height(jgetf_gdObject(l_layer)), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = jgetf_next(l_route); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0((jx(jgetf_points(l_route)) or_break jbody))) or_break jbody))), jfm) { break; }
            l_node: i64 = jr_own(jm_get_1((jx(jgetf_points(l_route)) or_break jbody), l_index)); defer jr_ldrop(&l_node);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_nextX: i64 = ji(ji(ji(l_x + jr_aget(l_node, 0)) - jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) + jidiv(jgetf_width(jgetf_gdObject(l_layer)), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_nextY: i64 = ji(ji(ji(l_y + jr_aget(l_node, 1)) - jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) + jidiv(jgetf_height(jgetf_gdObject(l_layer)), 2));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_drawLine_4(l_graphics, l_startX, l_startY, l_nextX, l_nextY);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_drawLine_4(l_graphics, l_startX, ji(l_startY + 1), l_nextX, ji(l_nextY + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_startX = l_nextX;
            jr_tpop(jfm);
            l_startY = l_nextY;
            jr_tpop(jfm);
            }
        }
        jm_setColor_1(l_graphics, l_previous);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPathMotion__m_limit_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jm_doubleValue_0(jm_getOrDefault_2(GDPathMotion__uget_speedLimits(this), l_layer, Double__s_valueOf_1(jd(0.0)))), jfm); }
    return 0;
}
GDPathMotion__m_setSpeedLimit_2 :: proc(this: i64, p_layer: i64, p_limit: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_limit: i64 = p_limit;
    jfm := jr_enter();
        jm_put_2(GDPathMotion__uget_speedLimits(this), l_layer, Double__s_valueOf_1(jr_dmax(jd(0.0), l_limit)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPathMotion__m_containsObstacle_1 :: proc(this: i64, p_obstacle: i64) -> i64 {
    l_obstacle: i64 = p_obstacle;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jnot(jm_isEmpty_0(GDPathMotion__uget_navigationCells(this)))) && jt(jm_contains_1(GDPathMotion__uget_navigationObstacles(this), jr_concat(jr_concat(jr_str("|"), (jx(jgetf_name(jgetf_gdObject(l_obstacle))) or_break jbody)), jr_str("|"))))), jfm); }
    }
    return 0;
}
GDPathMotion__m_traversable_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
        { return jr_tv(jb(jf(jm_cost_4(this, l_x, l_y, 0, 0)) > jf(jd(0.0))), jfm); }
    return 0;
}
GDPathMotion__m_setNavigation_8 :: proc(this: i64, p_cells: i64, p_x: i64, p_y: i64, p_width: i64, p_height: i64, p_cellWidth: i64, p_cellHeight: i64, p_obstacles: i64) -> i64 {
    l_cells: i64 = p_cells;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_cellWidth: i64 = p_cellWidth;
    l_cellHeight: i64 = p_cellHeight;
    l_obstacles: i64 = p_obstacles;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(jt(jb(GDPathMotion__uget_columns(this) == l_width)) && jt(jb(GDPathMotion__uget_rows(this) == l_height)))) && jt(jb(GDPathMotion__uget_originX(this) == l_x)))) && jt(jb(GDPathMotion__uget_originY(this) == l_y)))) && jt(jb(GDPathMotion__uget_cellWidth(this) == l_cellWidth)))) && jt(jb(GDPathMotion__uget_cellHeight(this) == l_cellHeight)))) && jt((jx(jm_equals_1(GDPathMotion__uget_navigationCells(this), l_cells)) or_break jbody)))) && jt((jx(jm_equals_1(GDPathMotion__uget_navigationObstacles(this), l_obstacles)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_length_0(l_cells)) or_break jbody) != ji(l_width * l_height))) || jt(jb(l_cellWidth < 1)))) || jt(jb(l_cellHeight < 1)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid scene navigation dimensions")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        GDPathMotion__uset_provider(this, (jx(jm_bake_3(GDPathMotion__sget_factory(), l_cells, l_width, l_height)) or_break jbody));
        jr_tpop(jfm);
        GDPathMotion__uset_navigationCells(this, l_cells);
        jr_tpop(jfm);
        GDPathMotion__uset_navigationObstacles(this, l_obstacles);
        jr_tpop(jfm);
        GDPathMotion__uset_originX(this, l_x);
        jr_tpop(jfm);
        GDPathMotion__uset_originY(this, l_y);
        jr_tpop(jfm);
        GDPathMotion__uset_columns(this, l_width);
        jr_tpop(jfm);
        GDPathMotion__uset_rows(this, l_height);
        jr_tpop(jfm);
        GDPathMotion__uset_cellWidth(this, l_cellWidth);
        jr_tpop(jfm);
        GDPathMotion__uset_cellHeight(this, l_cellHeight);
        jr_tpop(jfm);
    }
    return 0;
}
GDPathMotion__m_distanceSquared_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_route == 0)), jfm) {
            { return 0; }
        }
        l_dx: i64 = jl2d(ji(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) - jgetf_targetX(l_route)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jl2d(ji(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)) - jgetf_targetY(l_route)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jr_d2i((jd(jf(jd(jf(l_dx) * jf(l_dx))) + jf(jd(jf(l_dy) * jf(l_dy)))))), jfm); }
    }
    return 0;
}
GDPathMotion__m_moving_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_found_1(this, l_layer)) or_break jbody)) && jt(jb(jf(jm_speed_1(this, l_layer)) > jf(jd(0.0))))), jfm); }
    }
    return 0;
}
GDPathMotion__m_reached_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jnot(jm_containsKey_1(GDPathMotion__uget_routes(this), l_layer)), jfm); }
    return 0;
}
GDPathMotion__m_stepNavigation_12 :: proc(this: i64, p_layer: i64, p_state: i64, p_behavior: i64, p_elapsed: i64, p_speed: i64, p_acceleration: i64, p_rotate: i64, p_rotation: i64, p_offset: i64, p_prefix: i64, p_directions: i64, p_directionOffset: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_behavior: i64 = p_behavior;
    l_elapsed: i64 = p_elapsed;
    l_speed: i64 = p_speed;
    l_acceleration: i64 = p_acceleration;
    l_rotate: i64 = p_rotate;
    l_rotation: i64 = p_rotation;
    l_offset: i64 = p_offset;
    l_prefix: i64 = p_prefix;
    l_directions: i64 = p_directions;
    l_directionOffset: i64 = p_directionOffset;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_enabled_2(l_state, l_layer, l_behavior)) or_break jbody))), jfm) {
            jm_remove_1(GDPathMotion__uget_routes(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_width: i64 = jr_lmax(1, GDPathMotion__uget_cellWidth(this));
        jr_tpop(jfm);
        l_height: i64 = jr_lmax(1, GDPathMotion__uget_cellHeight(this));
        jr_tpop(jfm);
        jm_step_13(this, l_layer, l_elapsed, l_width, l_height, 1, l_speed, l_acceleration, l_rotate, l_rotation, l_offset, 0, GDPathMotion__uget_originX(this), GDPathMotion__uget_originY(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_moving_1(this, l_layer)) or_break jbody))) || jt(jb(l_directions <= 0)))) || jt((jx(jm_isEmpty_0(l_prefix)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = jd(jf(jgetf_heading(l_route)) - jf(l_directionOffset));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_direction: i64 = Math__s_floorMod_2(ji(Math__s_round_1(jd(jf(jd(jf(l_angle) * jf(jl2d(l_directions)))) / jf(jd(360.0))))), l_directions);
        jr_tpop(jfm);
        l_animation: i64 = jr_own(jm_getAnimation_1((jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_prefix, jr_strOfLong(l_direction)))); defer jr_ldrop(&l_animation);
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
GDPathMotion__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        GDPathMotion__uset_provider(this, GDPathMotion__sget_GRID());
        jr_tpop(jfm);
        GDPathMotion__uset_navigationCells(this, jr_str(""));
        jr_tpop(jfm);
        jm_clear_0(GDPathMotion__uget_obstacles(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPathMotion__uget_speedLimits(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPathMotion__uget_grids(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPathMotion__uget_routes(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPathMotion__m_beginFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDPathMotion__uget_obstacles(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPathMotion__m_obstacles_3 :: proc(this: i64, p_objects: i64, p_blocked: i64, p_cost: i64) -> i64 {
    l_objects: i64 = p_objects;
    l_blocked: i64 = p_blocked;
    l_cost: i64 = p_cost;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDPathMotion__uget_obstacles(this), (jx(Obstacle__new_2(l_objects, (jl2d((-1)) if jt(l_blocked) else jr_dmax(jd(1.0), l_cost)))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPathMotion__m_destination_3 :: proc(this: i64, p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_previous: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_previous);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_previous != 0)) && jt(jb((jx(jgetf_targetX(l_previous)) or_break jbody) == l_x)))) && jt(jb((jx(jgetf_targetY(l_previous)) or_break jbody) == l_y)))), jfm) {
            jsetf_failedRefresh(l_previous, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_route: i64 = jr_own(Route__new_3((jx(jgetf_gdObject(l_layer)) or_break jbody), l_x, l_y)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_previous != 0)) && jt(jb(Math__s_round_1(jgetf_x(l_previous)) == (jx(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))))) && jt(jb(Math__s_round_1(jgetf_y(l_previous)) == (jx(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))))), jfm) {
            jsetf_x(l_route, (jx(jgetf_x(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_y(l_route, (jx(jgetf_y(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_speed(l_route, (jx(jgetf_speed(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_angle(l_route, (jx(jgetf_angle(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_heading(l_route, (jx(jgetf_heading(l_previous)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_put_2(GDPathMotion__uget_routes(this), l_layer, l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_grid: i64 = jr_own(jm_get_1(GDPathMotion__uget_grids(this), l_layer)); defer jr_ldrop(&l_grid);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_grid != 0)), jfm) {
            jm_plan_8(this, l_route, l_layer, jr_aget(l_grid, 0), jr_aget(l_grid, 1), jb(jr_aget(l_grid, 2) != 0), jr_aget(l_grid, 3), jr_aget(l_grid, 4), (jx(jr_aget(l_grid, 5)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jm_isEmpty_0((jx(jgetf_points(l_route)) or_break jbody))) or_break jbody)) && jt(jb(l_previous != 0)))) && jt(jb(jgetf_next(l_previous) < (jx(jm_size_0((jx(jgetf_points(l_previous)) or_break jbody))) or_break jbody))))) && jt(jb(Math__s_round_1(jgetf_x(l_previous)) == (jx(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))))) && jt(jb(Math__s_round_1(jgetf_y(l_previous)) == (jx(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))))), jfm) {
                jsetf_failedRefresh(l_previous, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_put_2(GDPathMotion__uget_routes(this), l_layer, l_previous);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPathMotion__m_cellCost_6 :: proc(this: i64, p_costs: i64, p_index: i64, p_x: i64, p_y: i64, p_borderX: i64, p_borderY: i64) -> i64 {
    l_costs: i64 = jr_own(p_costs); defer jr_ldrop(&l_costs);
    l_index: i64 = p_index;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_borderX: i64 = p_borderX;
    l_borderY: i64 = p_borderY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jf((jx(jr_aget(l_costs, l_index)) or_break jbody)) == jf(jd(0.0)))), jfm) {
            jr_aset(l_costs, l_index, (jx(jm_cost_4(this, l_x, l_y, l_borderX, l_borderY)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv(jr_aget(l_costs, l_index), jfm); }
    }
    return 0;
}
GDPathMotion__m_cost_4 :: proc(this: i64, p_x: i64, p_y: i64, p_borderX: i64, p_borderY: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_borderX: i64 = p_borderX;
    l_borderY: i64 = p_borderY;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDPathMotion__uget_navigationCells(this))) or_break jbody))), jfm) {
            l_col: i64 = Math__s_floorDiv_2(ji(l_x - GDPathMotion__uget_originX(this)), GDPathMotion__uget_cellWidth(this));
            jr_tpop(jfm);
            l_row: i64 = Math__s_floorDiv_2(ji(l_y - GDPathMotion__uget_originY(this)), GDPathMotion__uget_cellHeight(this));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_col < 0)) || jt(jb(l_row < 0)))) || jt(jb(l_col >= GDPathMotion__uget_columns(this))))) || jt(jb(l_row >= GDPathMotion__uget_rows(this))))), jfm) {
                { return jl2d((-1)); }
            }
            { return jr_tv(jl2d(((-1) if jt(jb(jm_charAt_1(GDPathMotion__uget_navigationCells(this), ji(ji(l_row * GDPathMotion__uget_columns(this)) + l_col)) == 49)) else 1)), jfm); }
        }
        l_rate: i64 = jd(1.0);
        if true {
            jiterable_2 := jr_own(GDPathMotion__uget_obstacles(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_set: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_set); jr_tpop(jfm);
                if jexc != 0 { break; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0((jx(jgetf_objects(l_set)) or_break jbody))) or_break jbody))), jfm) { break; }
                l_obstacle: i64 = jr_own(jm_get_1((jx(jgetf_objects(l_set)) or_break jbody), l_i)); defer jr_ldrop(&l_obstacle);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isDestroyed_0(l_obstacle)) or_break jbody)), jfm) {
                    { continue; }
                }
                l_obj: i64 = jr_own(jgetf_gdObject(l_obstacle)); defer jr_ldrop(&l_obj);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= ji((jx(jm_X_0(l_obj)) or_break jbody) - l_borderX))) && jt(jb(l_x < ji(ji(jm_X_0(l_obj) + (jx(jgetf_width(l_obj)) or_break jbody)) + l_borderX))))) && jt(jb(l_y >= ji((jx(jm_Y_0(l_obj)) or_break jbody) - l_borderY))))) && jt(jb(l_y < ji(ji(jm_Y_0(l_obj) + (jx(jgetf_height(l_obj)) or_break jbody)) + l_borderY))))), jfm) {
                    if jr_tv(jt(jb(jf((jx(jgetf_cost(l_set)) or_break jbody)) < jf(jd(0.0)))), jfm) {
                        { return jl2d((-1)); }
                    }
                    l_rate = jr_dmax(l_rate, jgetf_cost(l_set));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_rate, jfm); }
    }
    return 0;
}
GDPathMotion__m_plan_8 :: proc(this: i64, p_route: i64, p_layer: i64, p_width: i64, p_height: i64, p_diagonal: i64, p_border: i64, p_offsetX: i64, p_offsetY: i64) -> i64 {
    l_route: i64 = jr_own(p_route); defer jr_ldrop(&l_route);
    l_layer: i64 = p_layer;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_diagonal: i64 = p_diagonal;
    l_border: i64 = p_border;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    jfm := jr_enter();
    jbody: {
        jsetf_pending(l_route, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_obj: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_obj);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(GDPathMotion__uget_provider(this) != GDPathMotion__sget_GRID())), jfm) {
            jm_findRoute_5(this, (jx(jm_X_0(l_obj)) or_break jbody), jm_Y_0(l_obj), jgetf_targetX(l_route), jgetf_targetY(l_route), (jx(jgetf_points(l_route)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        l_halfWidth: i64 = (0 if jt(jb(jt((jx(jm_hasPathOrigin_0(l_layer)) or_break jbody)) || jt(jnot(jm_isEmpty_0(GDPathMotion__uget_navigationCells(this)))))) else jidiv(jgetf_width(l_obj), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_halfHeight: i64 = (0 if jt(jb(jt((jx(jm_hasPathOrigin_0(l_layer)) or_break jbody)) || jt(jnot(jm_isEmpty_0(GDPathMotion__uget_navigationCells(this)))))) else jidiv(jgetf_height(l_obj), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_borderX: i64 = ji(l_halfWidth + l_border);
        jr_tpop(jfm);
        l_borderY: i64 = ji(l_halfHeight + l_border);
        jr_tpop(jfm);
        l_sx: i64 = Math__s_floorDiv_2(ji(ji(jm_X_0(l_obj) + l_halfWidth) - l_offsetX), l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sy: i64 = Math__s_floorDiv_2(ji(ji(jm_Y_0(l_obj) + l_halfHeight) - l_offsetY), l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_tx: i64 = Math__s_floorDiv_2(ji(ji(jgetf_targetX(l_route) + l_halfWidth) - l_offsetX), l_width);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_ty: i64 = Math__s_floorDiv_2(ji(ji(jgetf_targetY(l_route) + l_halfHeight) - l_offsetY), l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jb(jt(jb(l_sx != l_tx)) || jt(jb(l_sy != l_ty))))) && jt(jb(jf((jx(jm_cost_4(this, ji(ji(l_offsetX + ji(l_tx * l_width)) + jidiv(l_width, 2)), ji(ji(l_offsetY + ji(l_ty * l_height)) + jidiv(l_height, 2)), l_borderX, l_borderY)) or_break jbody)) < jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_left: i64 = ji(jr_lmin(l_sx, l_tx) - 32);
        jr_tpop(jfm);
        l_top: i64 = ji(jr_lmin(l_sy, l_ty) - 32);
        jr_tpop(jfm);
        l_cols: i64 = ji(jr_iabs(ji(l_tx - l_sx)) + 65);
        jr_tpop(jfm);
        l_rows: i64 = ji(jr_iabs(ji(l_ty - l_sy)) + 65);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jt(jb(l_cols < 1)) || jt(jb(l_rows < 1)))) || jt(jb(jlmul(l_cols, l_rows) > 1000000)))), jfm) {
            { return 0; }
        }
        l_size: i64 = ji(l_cols * l_rows);
        jr_tpop(jfm);
        l_start: i64 = ji(ji(ji((ji(l_sy - l_top)) * l_cols) + l_sx) - l_left);
        jr_tpop(jfm);
        l_end: i64 = ji(ji(ji((ji(l_ty - l_top)) * l_cols) + l_tx) - l_left);
        jr_tpop(jfm);
        l_distances: i64 = jr_own(jr_newArray(l_size)); defer jr_ldrop(&l_distances);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_costs: i64 = jr_own(jr_newArray(l_size)); defer jr_ldrop(&l_costs);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_parent: i64 = jr_own(jr_newArray(l_size)); defer jr_ldrop(&l_parent);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_visited: i64 = jr_own(jr_newArray(l_size)); defer jr_ldrop(&l_visited);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_queue: i64 = jr_own(PriorityQueue__new_0()); defer jr_ldrop(&l_queue);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_add_1(l_queue, (jx(Node__new_2(l_start, jd(0.0))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jnot((jx(jm_isEmpty_0(l_queue)) or_break jbody))), jfm) {
            l_id: i64 = jgetf_id(jm_remove_0(l_queue));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jr_aget(l_visited, l_id)) or_break jbody)), jfm) {
                { continue; }
            }
            jr_aset(l_visited, l_id, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_id == l_end)), jfm) {
                { break; }
            }
            l_x: i64 = jirem(l_id, l_cols);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jidiv(l_id, l_cols);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_dy: i64 = (-1); jr_tpop(jfm);
                jfirst_5 := true;
                for {
                    if !jfirst_5 {
                        l_dy = ji(l_dy + 1); jr_tpop(jfm);
                    }
                    jfirst_5 = false;
                    if !jr_tv(jt(jb(l_dy <= 1)), jfm) { break; }
                if true {
                    l_dx: i64 = (-1); jr_tpop(jfm);
                    jfirst_6 := true;
                    for {
                        if !jfirst_6 {
                            l_dx = ji(l_dx + 1); jr_tpop(jfm);
                        }
                        jfirst_6 = false;
                        if !jr_tv(jt(jb(l_dx <= 1)), jfm) { break; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jb(jt(jnot(l_diagonal)) && jt(jb(ji(l_dx * l_dy) != 0))))) || jt(jb(ji(l_x + l_dx) < 0)))) || jt(jb(ji(l_x + l_dx) >= l_cols)))) || jt(jb(ji(l_y + l_dy) < 0)))) || jt(jb(ji(l_y + l_dy) >= l_rows)))), jfm) {
                        { continue; }
                    }
                    l_next: i64 = ji(ji(l_id + l_dx) + ji(l_dy * l_cols));
                    jr_tpop(jfm);
                    if jr_tv(jt((jx(jr_aget(l_visited, l_next)) or_break jbody)), jfm) {
                        { continue; }
                    }
                    l_px: i64 = ji(ji(l_offsetX + ji((ji(ji(l_x + l_dx) + l_left)) * l_width)) + jidiv(l_width, 2));
                    jr_tpop(jfm);
                    l_py: i64 = ji(ji(l_offsetY + ji((ji(ji(l_y + l_dy) + l_top)) * l_height)) + jidiv(l_height, 2));
                    jr_tpop(jfm);
                    l_cost: i64 = jm_cellCost_6(this, l_costs, l_next, l_px, l_py, l_borderX, l_borderY);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jf(l_cost) < jf(jd(0.0)))) || jt((jb(jt(jb(ji(l_dx * l_dy) != 0)) && jt((jb(jt(jb(jf((jx(jm_cellCost_6(this, l_costs, ji(l_next - l_dx), ji(l_px - ji(l_dx * l_width)), l_py, l_borderX, l_borderY)) or_break jbody)) < jf(jd(0.0)))) || jt(jb(jf((jx(jm_cellCost_6(this, l_costs, ji(l_next - ji(l_dy * l_cols)), l_px, ji(l_py - ji(l_dy * l_height)), l_borderX, l_borderY)) or_break jbody)) < jf(jd(0.0)))))))))))), jfm) {
                        { continue; }
                    }
                    l_d: i64 = jd(jf(jr_aget(l_distances, l_id)) + jf(jd(jf(Math__s_hypot_2(jl2d(ji(l_dx * l_width)), jl2d(ji(l_dy * l_height)))) * jf(l_cost))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jf((jx(jr_aget(l_distances, l_next)) or_break jbody)) != jf(jd(0.0)))) && jt(jb(jf((jx(jr_aget(l_distances, l_next)) or_break jbody)) <= jf(l_d))))), jfm) {
                        { continue; }
                    }
                    jr_aset(l_distances, l_next, l_d);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_aset(l_parent, l_next, l_id);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_add_1(l_queue, (jx(Node__new_2(l_next, jd(jf(l_d) + jf(Math__s_hypot_2(jl2d(ji((ji(ji(ji(l_tx - l_x) - l_dx) - l_left)) * l_width)), jl2d(ji((ji(ji(ji(l_ty - l_y) - l_dy) - l_top)) * l_height))))))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
                }
            }
        }
        if jr_tv(jt(jnot((jx(jr_aget(l_visited, l_end)) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_add_1(jgetf_points(l_route), jr_arrayOf([]i64{jgetf_targetX(l_route), (jx(jgetf_targetY(l_route)) or_break jbody)}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_end != l_start)), jfm) {
            if true {
                l_v: i64 = jr_aget(l_parent, l_end); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_7 := true;
                for {
                    if !jfirst_7 {
                        l_v = jr_aget(l_parent, l_v); jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jfirst_7 = false;
                    if !jr_tv(jt(jb(l_v != l_start)), jfm) { break; }
                jm_add_1(jgetf_points(l_route), jr_arrayOf([]i64{ji(ji(ji(l_offsetX + ji((ji(jirem(l_v, l_cols) + l_left)) * l_width)) + jidiv(l_width, 2)) - l_halfWidth), ji(ji(ji(l_offsetY + ji((ji((jx(jidiv(l_v, l_cols)) or_break jbody) + l_top)) * l_height)) + jidiv(l_height, 2)) - l_halfHeight)}));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        Collections__s_reverse_1((jx(jgetf_points(l_route)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPathMotion__m_findRoute_5 :: proc(this: i64, p_x: i64, p_y: i64, p_tx: i64, p_ty: i64, p_points: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_tx: i64 = p_tx;
    l_ty: i64 = p_ty;
    l_points: i64 = p_points;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jnot((jx(jm_traversable_2(this, l_x, l_y)) or_break jbody))) || jt(jnot((jx(jm_traversable_2(this, l_tx, l_ty)) or_break jbody))))), jfm) {
            { return 0; }
        }
        l_path: i64 = jr_own(jm_findPath_4(GDPathMotion__uget_provider(this), jd2f(jd(jf(jd2f(jl2d(Math__s_floorDiv_2(ji(l_x - GDPathMotion__uget_originX(this)), GDPathMotion__uget_cellWidth(this))))) + jf(jd(0.5)))), jd2f(jd(jf(jd2f(jl2d(Math__s_floorDiv_2(ji(l_y - GDPathMotion__uget_originY(this)), GDPathMotion__uget_cellHeight(this))))) + jf(jd(0.5)))), jd2f(jd(jf(jd2f(jl2d(Math__s_floorDiv_2(ji(l_tx - GDPathMotion__uget_originX(this)), GDPathMotion__uget_cellWidth(this))))) + jf(jd(0.5)))), jd2f(jd(jf(jd2f(jl2d(Math__s_floorDiv_2(ji(l_ty - GDPathMotion__uget_originY(this)), GDPathMotion__uget_cellHeight(this))))) + jf(jd(0.5)))))); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(l_path)) or_break jbody) == 0)), jfm) {
            { return 0; }
        }
        if true {
            l_i: i64 = 3; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_i = ji(l_i + 3); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_i < ji((jx(jr_alen(l_path)) or_break jbody) - 3))), jfm) { break; }
            jm_add_1(l_points, jr_arrayOf([]i64{ji(GDPathMotion__uget_originX(this) + Math__s_roundFloat_1(jd2f(jd(jf(jr_aget(l_path, l_i)) * jf(jd2f(jl2d(GDPathMotion__uget_cellWidth(this)))))))), ji(GDPathMotion__uget_originY(this) + Math__s_roundFloat_1(jd2f(jd(jf((jx(jr_aget(l_path, ji(l_i + 1))) or_break jbody)) * jf(jd2f(jl2d(GDPathMotion__uget_cellHeight(this))))))))}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_add_1(l_points, jr_arrayOf([]i64{l_tx, l_ty}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPathMotion__m_step_13 :: proc(this: i64, p_layer: i64, p_milliseconds: i64, p_cellWidth: i64, p_cellHeight: i64, p_diagonal: i64, p_speed: i64, p_acceleration: i64, p_rotate: i64, p_rotationSpeed: i64, p_offset: i64, p_border: i64, p_offsetX: i64, p_offsetY: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_milliseconds: i64 = p_milliseconds;
    l_cellWidth: i64 = p_cellWidth;
    l_cellHeight: i64 = p_cellHeight;
    l_diagonal: i64 = p_diagonal;
    l_speed: i64 = p_speed;
    l_acceleration: i64 = p_acceleration;
    l_rotate: i64 = p_rotate;
    l_rotationSpeed: i64 = p_rotationSpeed;
    l_offset: i64 = p_offset;
    l_border: i64 = p_border;
    l_offsetX: i64 = p_offsetX;
    l_offsetY: i64 = p_offsetY;
    jfm := jr_enter();
    jbody: {
        l_route: i64 = jr_own(jm_get_1(GDPathMotion__uget_routes(this), l_layer)); defer jr_ldrop(&l_route);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPathMotion__uget_grids(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDPathMotion__uget_grids(this), l_layer, jr_arrayOf([]i64{jr_lmax(1, l_cellWidth), jr_lmax(1, l_cellHeight), (1 if jt(l_diagonal) else 0), l_border, l_offsetX, l_offsetY}));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(l_route == 0)) || jt(jb(l_milliseconds <= 0)))), jfm) {
            { return 0; }
        }
        l_obj: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_obj);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_pending(l_route)) or_break jbody)), jfm) {
            jm_plan_8(this, l_route, l_layer, jr_lmax(1, l_cellWidth), jr_lmax(1, l_cellHeight), l_diagonal, l_border, l_offsetX, l_offsetY);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_seconds: i64 = jd(jf(jl2d(l_milliseconds)) * jf(jd(0.001)));
        jr_tpop(jfm);
        l_limitSpeed: i64 = jm_doubleValue_0(jm_getOrDefault_2(GDPathMotion__uget_speedLimits(this), l_layer, Double__s_valueOf_1(l_speed)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_speed(l_route, (jr_dmin(l_limitSpeed, jd(jf((jx(jgetf_speed(l_route)) or_break jbody)) + jf(jd(jf(l_acceleration) * jf(l_seconds))))) if jt(jb(jf(l_acceleration) > jf(jd(0.0)))) else l_limitSpeed));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_remaining: i64 = jd(jf(jgetf_speed(l_route)) * jf(l_seconds));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jb(jt(jb(jgetf_next(l_route) < (jx(jm_size_0((jx(jgetf_points(l_route)) or_break jbody))) or_break jbody))) && jt(jb(jf(l_remaining) > jf(jd(0.0)))))), jfm) {
            l_point: i64 = jr_own(jm_get_1(jgetf_points(l_route), (jx(jgetf_next(l_route)) or_break jbody))); defer jr_ldrop(&l_point);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dx: i64 = jd(jf(jl2d(jr_aget(l_point, 0))) - jf(jgetf_x(l_route)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = jd(jf(jl2d(jr_aget(l_point, 1))) - jf(jgetf_y(l_route)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_distance: i64 = Math__s_hypot_2(l_dx, l_dy);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_distance) > jf(jd(0.0)))), jfm) {
                jsetf_heading(l_route, Math__s_toDegrees_1(Math__s_atan2_2(l_dy, l_dx)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(l_rotate) && jt(jb(jf(l_distance) > jf(jd(0.0)))))), jfm) {
                l_turn: i64 = Math__s_IEEEremainder_2(jd(jf(jd(jf(jgetf_heading(l_route)) + jf(l_offset))) - jf(jgetf_angle(l_route))), jd(360.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_limit: i64 = jd(jf(l_rotationSpeed) * jf(l_seconds));
                jr_tpop(jfm);
                jsetf_angle(l_route, jd(jf(jgetf_angle(l_route)) + jf(jr_dmax(jd(-jf(l_limit)), jr_dmin(l_turn, l_limit)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setAngle_2(l_obj, jr_i16(Math__s_round_1((jx(jgetf_angle(l_route)) or_break jbody))), l_layer);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf(l_distance) <= jf(l_remaining))), jfm) {
                jsetf_x(l_route, (jx(jl2d(jr_aget(l_point, 0))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_y(l_route, (jx(jl2d(jr_aget(l_point, 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_remaining = jd(jf(l_remaining) - jf(l_distance));
                jr_tpop(jfm);
                jsetf_next(l_route, ji(jgetf_next(l_route) + 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jsetf_x(l_route, jd(jf(jgetf_x(l_route)) + jf(jd(jf(jd(jf(l_dx) * jf(l_remaining))) / jf(l_distance)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_y(l_route, jd(jf(jgetf_y(l_route)) + jf(jd(jf(jd(jf(l_dy) * jf(l_remaining))) / jf(l_distance)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { break; }
            }
        }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jgetf_points(l_route)) or_break jbody))) or_break jbody))), jfm) {
            jm_setX_b_1(l_obj, ji(Math__s_round_1((jx(jgetf_x(l_route)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setY_b_1(l_obj, ji(Math__s_round_1((jx(jgetf_y(l_route)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updatePosition_0(l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jgetf_next(l_route) >= (jx(jm_size_0((jx(jgetf_points(l_route)) or_break jbody))) or_break jbody))), jfm) {
            jm_remove_1(GDPathMotion__uget_routes(this), l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}

// jinterface Navigation
// jouter Navigation GDPathMotion
// jabstract Navigation findPath_4
Navigation__sinit: i64 = 0;
Navigation__clinit :: proc() -> i64 {
    if Navigation__sinit != 0 { return 0; }
    Navigation__sinit = 1;
    return 0;
}

// jinterface NavigationFactory
// jouter NavigationFactory GDPathMotion
// jabstract NavigationFactory bake_3
NavigationFactory__sinit: i64 = 0;
NavigationFactory__clinit :: proc() -> i64 {
    if NavigationFactory__sinit != 0 { return 0; }
    NavigationFactory__sinit = 1;
    return 0;
}

// jclass GridNavigation extends Object implements Navigation
// jouter GridNavigation GDPathMotion
GridNavigation__sinit: i64 = 0;
GridNavigation__clinit :: proc() -> i64 {
    if GridNavigation__sinit != 0 { return jr_classInitAgain(GridNavigation__sinit, "org.allbinary.game.canvas.GDPathMotion$GridNavigation"); }
    GridNavigation__sinit = 1;
    Object__clinit();
    if jexc != 0 { GridNavigation__sinit = 2; }
    return 0;
}
GridNavigation__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GridNavigation__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GridNavigation__initFields(this);
}
GridNavigation__new_0 :: proc() -> i64 {
    if GridNavigation__sinit != 1 { GridNavigation__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GridNavigation, jsize_GridNavigation);
    GridNavigation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GridNavigation__m_findPath_4 :: proc(this: i64, p_startX: i64, p_startY: i64, p_endX: i64, p_endY: i64) -> i64 {
    l_startX: i64 = p_startX;
    l_startY: i64 = p_startY;
    l_endX: i64 = p_endX;
    l_endY: i64 = p_endY;
    jfm := jr_enter();
            { return jr_ret(jr_newArray(0), jfm); }
    return 0;
}

// jclass GridNavigationFactory extends Object implements NavigationFactory
// jouter GridNavigationFactory GDPathMotion
GridNavigationFactory__sinit: i64 = 0;
GridNavigationFactory__clinit :: proc() -> i64 {
    if GridNavigationFactory__sinit != 0 { return jr_classInitAgain(GridNavigationFactory__sinit, "org.allbinary.game.canvas.GDPathMotion$GridNavigationFactory"); }
    GridNavigationFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GridNavigationFactory__sinit = 2; }
    return 0;
}
GridNavigationFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GridNavigationFactory__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GridNavigationFactory__initFields(this);
}
GridNavigationFactory__new_0 :: proc() -> i64 {
    if GridNavigationFactory__sinit != 1 { GridNavigationFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GridNavigationFactory, jsize_GridNavigationFactory);
    GridNavigationFactory__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GridNavigationFactory__m_bake_3 :: proc(this: i64, p_cells: i64, p_columns: i64, p_rows: i64) -> i64 {
    l_cells: i64 = p_cells;
    l_columns: i64 = p_columns;
    l_rows: i64 = p_rows;
    jfm := jr_enter();
            { return jr_ret(GDPathMotion__sget_GRID(), jfm); }
    return 0;
}

// jclass Obstacle extends Object
// jfield Obstacle objects cost
// jref Obstacle objects
// jouter Obstacle GDPathMotion
Obstacle__sinit: i64 = 0;
Obstacle__clinit :: proc() -> i64 {
    if Obstacle__sinit != 0 { return jr_classInitAgain(Obstacle__sinit, "org.allbinary.game.canvas.GDPathMotion$Obstacle"); }
    Obstacle__sinit = 1;
    Object__clinit();
    if jexc != 0 { Obstacle__sinit = 2; }
    return 0;
}
Obstacle__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Obstacle__init_2 :: proc(this: i64, p_objects: i64, p_cost: i64) -> i64 {
    l_objects: i64 = p_objects;
    l_cost: i64 = p_cost;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Obstacle__initFields(this);
    jfm := jr_enter();
            Obstacle__uset_objects(this, l_objects);
            jr_tpop(jfm);
            Obstacle__uset_cost(this, l_cost);
            jr_tpop(jfm);
    return 0;
}
Obstacle__new_2 :: proc(p_objects: i64, p_cost: i64) -> i64 {
    if Obstacle__sinit != 1 { Obstacle__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Obstacle, jsize_Obstacle);
    Obstacle__init_2(this, p_objects, p_cost);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Node extends Object implements Comparable
// jfield Node id score
// jouter Node GDPathMotion
Node__sinit: i64 = 0;
Node__clinit :: proc() -> i64 {
    if Node__sinit != 0 { return jr_classInitAgain(Node__sinit, "org.allbinary.game.canvas.GDPathMotion$Node"); }
    Node__sinit = 1;
    Object__clinit();
    if jexc != 0 { Node__sinit = 2; }
    return 0;
}
Node__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Node__init_2 :: proc(this: i64, p_id: i64, p_score: i64) -> i64 {
    l_id: i64 = p_id;
    l_score: i64 = p_score;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Node__initFields(this);
    jfm := jr_enter();
            Node__uset_id(this, l_id);
            jr_tpop(jfm);
            Node__uset_score(this, l_score);
            jr_tpop(jfm);
    return 0;
}
Node__new_2 :: proc(p_id: i64, p_score: i64) -> i64 {
    if Node__sinit != 1 { Node__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Node, jsize_Node);
    Node__init_2(this, p_id, p_score);
    if jexc != 0 { return 0; }
    return this;
}
Node__m_compareTo_1 :: proc(this: i64, p_other: i64) -> i64 {
    l_other: i64 = p_other;
    jfm := jr_enter();
    jbody: {
            { return jr_tv(Double__s_compare_2(Node__uget_score(this), (jx(jgetf_score(l_other)) or_break jbody)), jfm); }
    }
    return 0;
}

// jclass Route extends Object
// jfield Route points x y speed angle heading targetX targetY next pending failedRefresh
// jref Route points
// jouter Route GDPathMotion
Route__sinit: i64 = 0;
Route__clinit :: proc() -> i64 {
    if Route__sinit != 0 { return jr_classInitAgain(Route__sinit, "org.allbinary.game.canvas.GDPathMotion$Route"); }
    Route__sinit = 1;
    Object__clinit();
    if jexc != 0 { Route__sinit = 2; }
    return 0;
}
Route__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Route__uset_points(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    Route__uset_pending(this, 1);
    jr_tpop(jfm);
    return 0;
}
Route__init_3 :: proc(this: i64, p_anyType: i64, p_x: i64, p_y: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Route__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
            Route__uset_x(this, (jx(jl2d(jm_X_0(l_anyType))) or_break jbody));
            jr_tpop(jfm);
            Route__uset_y(this, (jx(jl2d(jm_Y_0(l_anyType))) or_break jbody));
            jr_tpop(jfm);
            Route__uset_angle(this, (jx(jl2d(jm_Angle_0(l_anyType))) or_break jbody));
            jr_tpop(jfm);
            Route__uset_targetX(this, l_x);
            jr_tpop(jfm);
            Route__uset_targetY(this, l_y);
            jr_tpop(jfm);
    }
    return 0;
}
Route__new_3 :: proc(p_anyType: i64, p_x: i64, p_y: i64) -> i64 {
    if Route__sinit != 1 { Route__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Route, jsize_Route);
    Route__init_3(this, p_anyType, p_x, p_y);
    if jexc != 0 { return 0; }
    return this;
}

