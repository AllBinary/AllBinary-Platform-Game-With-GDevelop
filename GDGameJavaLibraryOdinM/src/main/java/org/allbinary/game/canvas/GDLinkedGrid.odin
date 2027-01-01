// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.IdentityHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.util.BasicArrayList

// jclass GDLinkedGrid extends Object
GDLinkedGrid__sinit: i64 = 0;
GDLinkedGrid__sv_DISTANCE: i64 = 0;
GDLinkedGrid__sget_DISTANCE :: proc() -> i64 { return jr_str("__linkTools.weightSum"); }
GDLinkedGrid__sset_DISTANCE :: proc(v: i64) -> i64 { if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDLinkedGrid__sv_DISTANCE, v); return v; }
GDLinkedGrid__clinit :: proc() -> i64 {
    if GDLinkedGrid__sinit != 0 { return jr_classInitAgain(GDLinkedGrid__sinit, "org.allbinary.game.canvas.GDLinkedGrid"); }
    GDLinkedGrid__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDLinkedGrid__sv_DISTANCE, jr_str("__linkTools.weightSum"));
    jr_tpop(jfm);
    if jexc != 0 { GDLinkedGrid__sinit = 2; }
    return 0;
}
GDLinkedGrid__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDLinkedGrid__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDLinkedGrid__initFields(this);
    return 0;
}
GDLinkedGrid__new_0 :: proc() -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDLinkedGrid, jsize_GDLinkedGrid);
    GDLinkedGrid__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDLinkedGrid__s_enqueue_2 :: proc(p_open: i64, p_node: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_open: i64 = p_open;
    l_node: i64 = p_node;
    jfm := jr_enter();
    jbody: {
        l_left: i64 = 0;
        l_right: i64 = jm_size_0(l_open);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jb(l_left < l_right)), jfm) {
            l_middle: i64 = jidiv((ji(l_left + l_right)), 2);
            jr_tpop(jfm);
            l_current: i64 = jr_own(jm_get_1(l_open, l_middle)); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jf(jgetf_cost(l_current)) < jf((jx(jgetf_cost(l_node)) or_break jbody)))) || jt((jb(jt(jb(jf(jgetf_cost(l_current)) == jf((jx(jgetf_cost(l_node)) or_break jbody)))) && jt(jb(jgetf_depth(l_current) < (jx(jgetf_depth(l_node)) or_break jbody)))))))), jfm) {
                l_right = l_middle;
                jr_tpop(jfm);
            } else {
                l_left = ji(l_middle + 1);
                jr_tpop(jfm);
            }
        }
        jm_add_2(l_open, l_left, l_node);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDLinkedGrid__s_pathAction_2 :: proc(p_data: i64, p_operation: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = jr_own(p_data); defer jr_ldrop(&l_data);
    l_operation: i64 = p_operation;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(l_data, jm_p_1(l_data, 0), (jx(jgetf_selection(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_terrain: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_terrain);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_destinations: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_destinations);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(l_operation, jr_str("MoveTo"))) or_break jbody)), jfm) {
            jm_collect_2(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody), l_terrain);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_collect_2(l_data, (jx(jm_p_1(l_data, 3)) or_break jbody), l_destinations);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_result: i64 = 0;
        if true {
            jsetf_selected(l_data, 0); jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    jsetf_selected(l_data, ji(jgetf_selected(l_data) + 1)); jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(jgetf_selected(l_data) < (jx(jm_size_0((jx(jgetf_selection(l_data)) or_break jbody))) or_break jbody))), jfm) { break; }
            l_actor: i64 = jr_own(jm_get_1(jgetf_selection(l_data), (jx(jgetf_selected(l_data)) or_break jbody))); defer jr_ldrop(&l_actor);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_actor)) or_break jbody)), jfm) {
                { continue; }
            }
            if jr_tv(jt((jx(jm_equals_1(l_operation, jr_str("MoveTo"))) or_break jbody)), jfm) {
                l_motion: i64 = jr_own(Motion__new_0()); defer jr_ldrop(&l_motion);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_route_5(l_motion, l_data, l_actor, l_terrain, l_destinations, (jx(jm_text_1(l_data, (jx(jm_p_1(l_data, 4)) or_break jbody))) or_break jbody))) or_break jbody)), jfm) {
                    jm_put_2((jx(jgetf_linkMotion(jgetf_state(l_data))) or_break jbody), l_actor, l_motion);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_result = 1;
                    jr_tpop(jfm);
                } else {
                    jm_remove_1((jx(jgetf_linkMotion(jgetf_state(l_data))) or_break jbody), l_actor);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                { continue; }
            }
            l_motion: i64 = jr_own(jm_get_1((jx(jgetf_linkMotion(jgetf_state(l_data))) or_break jbody), l_actor)); defer jr_ldrop(&l_motion);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_motion == 0)), jfm) {
                { continue; }
            }
            if jr_tv(jt((jx(jm_equals_1(l_operation, jr_str("ForgetPath"))) or_break jbody)), jfm) {
                jm_remove_1((jx(jgetf_linkMotion(jgetf_state(l_data))) or_break jbody), l_actor);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_result = 1;
                jr_tpop(jfm);
            } else if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(l_operation, jr_str("HasReachedNode"))) or_break jbody)) && jt((jx(jgetf_atNode(l_motion)) or_break jbody)))) || jt(jb(jt((jx(jm_equals_1(l_operation, jr_str("HasReachedDestination"))) or_break jbody)) && jt((jx(jm_arrived_0(l_motion)) or_break jbody)))))) || jt(jb(jt((jx(jm_equals_1(l_operation, jr_str("IsMoving"))) or_break jbody)) && jt((jx(jm_moving_0(l_motion)) or_break jbody)))))), jfm) {
                l_result = 1;
                jr_tpop(jfm);
            }
            }
        }
        { return jr_tv(l_result, jfm); }
    }
    return 0;
}
GDLinkedGrid__s_reach_3 :: proc(p_data: i64, p_node: i64, p_weighted: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = p_data;
    l_node: i64 = p_node;
    l_weighted: i64 = p_weighted;
    jfm := jr_enter();
    jbody: {
        l_matches: i64 = jr_own(jm_picks_1((jx(jgetf_state(l_data)) or_break jbody), l_node)); defer jr_ldrop(&l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_reset_0(l_matches);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_candidates: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collectScene_2(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody), l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_8 := jr_own(l_candidates); defer jr_ldrop(&jiterable_8); jr_tpop(jfm);
            jiterator_8 := jr_own(jm_iterator_0(jiterable_8)); defer jr_ldrop(&jiterator_8); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_8), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_8)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            jm_consider_1(l_matches, l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody), l_candidates);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_available: i64 = jr_own(IdentityHashMap__new_0()); defer jr_ldrop(&l_available);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_9 := jr_own(l_candidates); defer jr_ldrop(&jiterable_9); jr_tpop(jfm);
            jiterator_9 := jr_own(jm_iterator_0(jiterable_9)); defer jr_ldrop(&jiterator_9); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_9), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_9)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_layer)) or_break jbody))), jfm) {
                jm_put_2(l_available, l_layer, Boolean__sget_TRUE());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            }
        }
        if jexc != 0 { return 0; }
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody), l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_targets)) or_break jbody)) || jt((jx(jm_isEmpty_0(l_available)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_initial: i64 = jr_own((jm_text_1(l_data, (jx(jm_p_1(l_data, 3)) or_break jbody)) if jt(l_weighted) else jr_str(""))); defer jr_ldrop(&l_initial);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_limit: i64 = jm_n_1(l_data, (4 if jt(l_weighted) else 3));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_costClass: i64 = jr_own(jm_text_1(l_data, (jx(jm_p_1(l_data, (5 if jt(l_weighted) else 4))) or_break jbody))); defer jr_ldrop(&l_costClass);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_maxDepth: i64 = (jm_n_1(l_data, 6) if jt(l_weighted) else jl2d(Integer__sget_MAX_VALUE()));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_skipFirst: i64 = jb(jt(l_weighted) && jt((jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(l_data, 7)) or_break jbody))) or_break jbody)) || jt(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(l_data, 7)) or_break jbody)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_path: i64 = jr_own(jr_concat(jr_str("linktools_Cost."), l_costClass)); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        l_open: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_open);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_10 := jr_own(l_targets); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                l_target: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_target); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)), jfm) {
                { continue; }
            }
            l_start: i64 = (jd(0.0) if jt(jm_isEmpty_0(l_initial)) else jm_numericVariable_2(l_data, (jx(jgetf_gdObject(l_target)) or_break jbody), l_initial));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(jgetf_variables(l_data), (jx(jgetf_gdObject(l_target)) or_break jbody), GDLinkedGrid__sget_DISTANCE(), Double__s_valueOf_1(l_start));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDLinkedGrid__s_enqueue_2(l_open, (jx(Node__new_3(l_target, l_start, 0)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        l_found: i64 = 0;
        for jr_tv(jt(jnot((jx(jm_isEmpty_0(l_open)) or_break jbody))), jfm) {
            l_current: i64 = jr_own(jm_removeAt_1(l_open, ji((jx(jm_size_0(l_open)) or_break jbody) - 1))); defer jr_ldrop(&l_current);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf((jx(jl2d(jgetf_depth(l_current))) or_break jbody)) >= jf(l_maxDepth))), jfm) {
                { continue; }
            }
            l_links: i64 = jr_own(jgetf_linkedGDGameLayerList(jgetf_layer(l_current))); defer jr_ldrop(&l_links);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_12 := true;
                for {
                    if !jfirst_12 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_12 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_links)) or_break jbody))), jfm) { break; }
                l_next: i64 = jr_own(jm_get_1(l_links, l_i)); defer jr_ldrop(&l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_containsKey_1(l_available, l_next)) or_break jbody))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_costClass)) or_break jbody))) && jt(jnot((jx(jm_has_2(jgetf_variables(l_data), (jx(jgetf_gdObject(l_next)) or_break jbody), l_path)) or_break jbody))))), jfm) {
                    { continue; }
                }
                l_terrain: i64 = (jd(1.0) if jt(jm_isEmpty_0(l_costClass)) else jm_numericVariable_2(l_data, (jx(jgetf_gdObject(l_next)) or_break jbody), l_path));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_cost: i64 = (l_terrain if jt(jb(jt(jb(jf(l_terrain) == jf(jd(0.0)))) || jt(l_weighted))) else jd(1.0));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(jd(jf((jx(jgetf_cost(l_current)) or_break jbody)) + jf(l_cost))) > jf(l_limit))), jfm) {
                    { continue; }
                }
                l_sum: i64 = (jgetf_cost(l_current) if jt(jb(jt(l_skipFirst) && jt(jb(jgetf_depth(l_current) == 0)))) else jd(jf(jgetf_cost(l_current)) + jf(l_cost)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_remove_1(l_available, l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_include_1(l_matches, l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_found = 1;
                jr_tpop(jfm);
                jm_set_3(jgetf_variables(l_data), (jx(jgetf_gdObject(l_next)) or_break jbody), GDLinkedGrid__sget_DISTANCE(), Double__s_valueOf_1(l_sum));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                GDLinkedGrid__s_enqueue_2(l_open, (jx(Node__new_3(l_next, l_sum, ji((jx(jgetf_depth(l_current)) or_break jbody) + 1))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        { return jr_tv(l_found, jfm); }
    }
    return 0;
}
GDLinkedGrid__s_snap_1 :: proc(p_data: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        l_width: i64 = jm_n_1(l_data, 2);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jm_n_1(l_data, 3);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jb(jt(jb(jf(l_width) > jf(jd(0.0)))) && jt(jb(jf(l_height) > jf(jd(0.0)))))))), jfm) {
            { return 0; }
        }
        l_offsetX: i64 = jm_n_1(l_data, 4);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_offsetY: i64 = jm_n_1(l_data, 5);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, jm_p_1(l_data, 1), (jx(jgetf_selection(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_13 := jr_own((jx(jgetf_selection(l_data)) or_break jbody)); defer jr_ldrop(&jiterable_13); jr_tpop(jfm);
            jiterator_13 := jr_own(jm_iterator_0(jiterable_13)); defer jr_ldrop(&jiterator_13); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_13), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_13)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_x: i64 = jd(jf((jd(jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetX)))) / jf(l_width));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_y: i64 = jd(jf((jd(jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) - jf(l_offsetY)))) / jf(l_height));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_col: i64 = Math__s_round_1(jd(jf(jd(2.0)) * jf(l_x)));
            jr_tpop(jfm);
            l_row: i64 = Math__s_round_1(jd(jf(jd(2.0)) * jf(l_y)));
            jr_tpop(jfm);
            if jr_tv(jt(jb(jlrem((jladd(l_col, l_row)), 2) != 0)), jfm) {
                l_dx: i64 = jd(jf(l_x) - jf(jd(jf(jl2d(l_col)) * jf(jd(0.5)))));
                jr_tpop(jfm);
                l_dy: i64 = jd(jf(l_y) - jf(jd(jf(jl2d(l_row)) * jf(jd(0.5)))));
                jr_tpop(jfm);
                if jr_tv(jt(jb(jf(jr_dabs(l_dx)) > jf(jr_dabs(l_dy)))), jfm) {
                    l_col = jladd(l_col, (1 if jt(jb(jf(l_dx) > jf(jd(0.0)))) else (-1)));
                    jr_tpop(jfm);
                } else {
                    l_row = jladd(l_row, (1 if jt(jb(jf(l_dy) > jf(jd(0.0)))) else (-1)));
                    jr_tpop(jfm);
                }
            }
            jm_setPosition_3(l_layer, ji(Math__s_round_1(jd(jf(l_offsetX) + jf(jd(jf(jd(jf(jl2d(l_col)) * jf(jd(0.5)))) * jf(l_width)))))), ji(Math__s_round_1(jd(jf(l_offsetY) + jf(jd(jf(jd(jf(jl2d(l_row)) * jf(jd(0.5)))) * jf(l_height)))))), (jx(jm_getZP_0(l_layer)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_layer, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDLinkedGrid__s_linkIsometric_1 :: proc(p_data: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = p_data;
    jfm := jr_enter();
    jbody: {
        l_width: i64 = jm_n_1(l_data, 3);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jm_n_1(l_data, 4);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jb(jt(jb(jf(l_width) > jf(jd(0.0)))) && jt(jb(jf(l_height) > jf(jd(0.0)))))))), jfm) {
            { return 0; }
        }
        l_diagonal: i64 = jb(jt((jx(jm_equalsIgnoreCase_1(jr_str("yes"), (jx(jm_p_1(l_data, 5)) or_break jbody))) or_break jbody)) || jt(jm_equalsIgnoreCase_1(jr_str("true"), (jx(jm_p_1(l_data, 5)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_neighbors: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, jm_p_1(l_data, 1), (jx(jgetf_selection(l_data)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, (jx(jm_p_1(l_data, 2)) or_break jbody), l_neighbors);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_14 := jr_own((jx(jgetf_selection(l_data)) or_break jbody)); defer jr_ldrop(&jiterable_14); jr_tpop(jfm);
            jiterator_14 := jr_own(jm_iterator_0(jiterable_14)); defer jr_ldrop(&jiterator_14); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_14), jfm) != 0 {
                l_source: i64 = jr_own(jm_next_0(jiterator_14)); defer jr_ldrop(&l_source); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)), jfm) {
                { continue; }
            }
            if true {
                jiterable_15 := jr_own(l_neighbors); defer jr_ldrop(&jiterable_15); jr_tpop(jfm);
                jiterator_15 := jr_own(jm_iterator_0(jiterable_15)); defer jr_ldrop(&jiterator_15); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_15), jfm) != 0 {
                    l_neighbor: i64 = jr_own(jm_next_0(jiterator_15)); defer jr_ldrop(&l_neighbor); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(l_source == l_neighbor)) || jt((jx(jm_isDestroyed_0(l_neighbor)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_x: i64 = jl2d(jr_iabs(ji(jm_X_0((jx(jgetf_gdObject(l_source)) or_break jbody)) - jm_X_0((jx(jgetf_gdObject(l_neighbor)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_y: i64 = jl2d(jr_iabs(ji(jm_Y_0((jx(jgetf_gdObject(l_source)) or_break jbody)) - jm_Y_0((jx(jgetf_gdObject(l_neighbor)) or_break jbody)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(GDLinkedGrid__s_inCell_4(jd(jf(l_x) - jf(jd(jf(l_width) * jf(jd(0.5))))), jd(jf(l_y) - jf(jd(jf(l_height) * jf(jd(0.5))))), l_width, l_height)) or_break jbody)) || jt((jb(jt(l_diagonal) && jt((jb(jt((jx(GDLinkedGrid__s_inCell_4(jd(jf(l_x) - jf(l_width)), l_y, l_width, l_height)) or_break jbody)) || jt((jx(GDLinkedGrid__s_inCell_4(l_x, jd(jf(l_y) - jf(l_height)), l_width, l_height)) or_break jbody)))))))))), jfm) {
                    GDInstruction__s_link_2(l_source, l_neighbor);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDLinkedGrid__s_inCell_4 :: proc(p_x: i64, p_y: i64, p_width: i64, p_height: i64) -> i64 {
    if GDLinkedGrid__sinit != 1 { GDLinkedGrid__clinit(); if jexc != 0 { return 0; } }
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        { return jr_tv(jb(jf(jd(jf(jd(jf(jr_dabs(l_x)) / jf(l_width))) + jf(jd(jf(jr_dabs(l_y)) / jf(l_height))))) < jf(jd(0.5))), jfm); }
    return 0;
}

// jclass Node extends Object
// jfield Node layer cost depth
// jref Node layer
// jouter Node GDLinkedGrid
Node__sinit: i64 = 0;
Node__clinit :: proc() -> i64 {
    if Node__sinit != 0 { return jr_classInitAgain(Node__sinit, "org.allbinary.game.canvas.GDLinkedGrid$Node"); }
    Node__sinit = 1;
    Object__clinit();
    if jexc != 0 { Node__sinit = 2; }
    return 0;
}
Node__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Node__init_3 :: proc(this: i64, p_layer: i64, p_cost: i64, p_depth: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_cost: i64 = p_cost;
    l_depth: i64 = p_depth;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Node__initFields(this);
    jfm := jr_enter();
            Node__uset_layer(this, l_layer);
            jr_tpop(jfm);
            Node__uset_cost(this, l_cost);
            jr_tpop(jfm);
            Node__uset_depth(this, l_depth);
            jr_tpop(jfm);
    return 0;
}
Node__new_3 :: proc(p_layer: i64, p_cost: i64, p_depth: i64) -> i64 {
    if Node__sinit != 1 { Node__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Node, jsize_Node);
    Node__init_3(this, p_layer, p_cost, p_depth);
    if jexc != 0 { return 0; }
    return this;
}

// jclass Motion extends Object
// jfield Motion path next x y speed atNode
// jref Motion path
// jouter Motion GDLinkedGrid
Motion__sinit: i64 = 0;
Motion__clinit :: proc() -> i64 {
    if Motion__sinit != 0 { return jr_classInitAgain(Motion__sinit, "org.allbinary.game.canvas.GDLinkedGrid$Motion"); }
    Motion__sinit = 1;
    Object__clinit();
    if jexc != 0 { Motion__sinit = 2; }
    return 0;
}
Motion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Motion__uset_path(this, ArrayList__new_0());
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
Motion__m_moving_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            { return jr_tv(jb(Motion__uget_next(this) < jm_size_0(Motion__uget_path(this))), jfm); }
    return 0;
}
Motion__m_arrived_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
            { return jr_tv(jb(jt(Motion__uget_atNode(this)) && jt(jnot(jm_moving_0(this)))), jfm); }
    return 0;
}
Motion__m_route_5 :: proc(this: i64, p_data: i64, p_actor: i64, p_terrain: i64, p_destinations: i64, p_costClass: i64) -> i64 {
    l_data: i64 = p_data;
    l_actor: i64 = p_actor;
    l_terrain: i64 = p_terrain;
    l_destinations: i64 = p_destinations;
    l_costClass: i64 = p_costClass;
    jfm := jr_enter();
    jbody: {
            jm_clear_0(Motion__uget_path(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Motion__uset_next(this, 0);
            jr_tpop(jfm);
            Motion__uset_atNode(this, 0);
            jr_tpop(jfm);
            Motion__uset_speed(this, jd(0.0));
            jr_tpop(jfm);
            Motion__uset_x(this, (jx(jl2d(jm_X_0((jx(jgetf_gdObject(l_actor)) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            Motion__uset_y(this, (jx(jl2d(jm_Y_0((jx(jgetf_gdObject(l_actor)) or_break jbody)))) or_break jbody));
            jr_tpop(jfm);
            l_toward: i64 = jr_own(IdentityHashMap__new_0()); defer jr_ldrop(&l_toward);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_available: i64 = jr_own(IdentityHashMap__new_0()); defer jr_ldrop(&l_available);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_2 := jr_own(l_terrain); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
                jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                    l_cell: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_cell); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_cell)) or_break jbody))), jfm) {
                    jm_put_2(l_available, l_cell, Boolean__sget_TRUE());
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            l_open: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_open);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                jiterable_3 := jr_own(l_destinations); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
                jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                    l_destination: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_destination); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_destination)) or_break jbody))), jfm) {
                    jm_add_1(l_open, (jx(Node__new_3(l_destination, jd(0.0), 0)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_remove_1(l_available, l_destination);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jexc != 0 { return 0; }
            l_field: i64 = jr_own(jr_concat(jr_str("linktools_Cost."), l_costClass)); defer jr_ldrop(&l_field);
            jr_tpop(jfm);
            for jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_open)) or_break jbody))) && jt(jnot((jx(jm_containsKey_1(l_toward, l_actor)) or_break jbody))))), jfm) {
                l_current: i64 = jr_own(jm_removeAt_1(l_open, ji((jx(jm_size_0(l_open)) or_break jbody) - 1))); defer jr_ldrop(&l_current);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_linked: i64 = jr_own(jgetf_linkedGDGameLayerList(jgetf_layer(l_current))); defer jr_ldrop(&l_linked);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_i: i64 = 0; jr_tpop(jfm);
                    jfirst_5 := true;
                    for {
                        if !jfirst_5 {
                            l_i = ji(l_i + 1); jr_tpop(jfm);
                        }
                        jfirst_5 = false;
                        if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_linked)) or_break jbody))), jfm) { break; }
                    l_adjacent: i64 = jr_own(jm_get_1(l_linked, l_i)); defer jr_ldrop(&l_adjacent);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_adjacent == l_actor)), jfm) {
                        jm_put_2(l_toward, l_actor, (jx(jgetf_layer(l_current)) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { break; }
                    }
                    if jr_tv(jt(jb((jx(jm_remove_1(l_available, l_adjacent)) or_break jbody) == 0)), jfm) {
                        { continue; }
                    }
                    if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(l_costClass)) or_break jbody))) && jt(jnot((jx(jm_has_2(jgetf_variables(l_data), (jx(jgetf_gdObject(l_adjacent)) or_break jbody), l_field)) or_break jbody))))), jfm) {
                        { continue; }
                    }
                    l_weight: i64 = (jd(1.0) if jt(jm_isEmpty_0(l_costClass)) else jm_numericVariable_2(l_data, (jx(jgetf_gdObject(l_adjacent)) or_break jbody), l_field));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_put_2(l_toward, l_adjacent, (jx(jgetf_layer(l_current)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    GDLinkedGrid__s_enqueue_2(l_open, (jx(Node__new_3(l_adjacent, jd(jf(jgetf_cost(l_current)) + jf(l_weight)), ji((jx(jgetf_depth(l_current)) or_break jbody) + 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    }
                }
            }
            l_step: i64 = jr_own(l_actor); defer jr_ldrop(&l_step);
            jr_tpop(jfm);
            for jr_tv(jt((jx(jm_containsKey_1(l_toward, l_step)) or_break jbody)), jfm) {
                l_destination: i64 = jr_own(jm_get_1(l_toward, l_step)); defer jr_ldrop(&l_destination);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jm_X_0((jx(jgetf_gdObject(l_destination)) or_break jbody)) != (jx(jm_X_0((jx(jgetf_gdObject(l_step)) or_break jbody))) or_break jbody))) || jt(jb(jm_Y_0((jx(jgetf_gdObject(l_destination)) or_break jbody)) != (jx(jm_Y_0((jx(jgetf_gdObject(l_step)) or_break jbody))) or_break jbody))))), jfm) {
                    jm_add_1(Motion__uget_path(this), jr_arrayOf([]i64{jm_X_0((jx(jgetf_gdObject(l_destination)) or_break jbody)), (jx(jm_Y_0((jx(jgetf_gdObject(l_destination)) or_break jbody))) or_break jbody)}));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jr_lset(&l_step, l_destination);
                jr_tpop(jfm);
            }
            { return jr_tv(jm_moving_0(this), jfm); }
    }
    return 0;
}
Motion__m_step_7 :: proc(this: i64, p_actor: i64, p_millis: i64, p_acceleration: i64, p_maximum: i64, p_rotate: i64, p_rotationSpeed: i64, p_offset: i64) -> i64 {
    l_actor: i64 = p_actor;
    l_millis: i64 = p_millis;
    l_acceleration: i64 = p_acceleration;
    l_maximum: i64 = p_maximum;
    l_rotate: i64 = p_rotate;
    l_rotationSpeed: i64 = p_rotationSpeed;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jnot((jx(jm_moving_0(this)) or_break jbody))), jfm) {
                { return 0; }
            }
            l_dt: i64 = jd(jf(jl2d(l_millis)) / jf(jd(1000.0)));
            jr_tpop(jfm);
            Motion__uset_speed(this, jr_dmin(l_maximum, jd(jf(Motion__uget_speed(this)) + jf(jd(jf(l_acceleration) * jf(l_dt))))));
            jr_tpop(jfm);
            l_target: i64 = jr_own(jm_get_1(Motion__uget_path(this), Motion__uget_next(this))); defer jr_ldrop(&l_target);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dx: i64 = jd(jf(jl2d(jr_aget(l_target, 0))) - jf(Motion__uget_x(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_dy: i64 = jd(jf(jl2d(jr_aget(l_target, 1))) - jf(Motion__uget_y(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_remaining: i64 = Math__s_hypot_2(l_dx, l_dy);
            jr_tpop(jfm);
            l_travel: i64 = jd(jf(Motion__uget_speed(this)) * jf(l_dt));
            jr_tpop(jfm);
            Motion__uset_atNode(this, jb(jf(l_remaining) <= jf(l_travel)));
            jr_tpop(jfm);
            if jr_tv(jt(Motion__uget_atNode(this)), jfm) {
                Motion__uset_x(this, (jx(jl2d(jr_aget(l_target, 0))) or_break jbody));
                jr_tpop(jfm);
                Motion__uset_y(this, (jx(jl2d(jr_aget(l_target, 1))) or_break jbody));
                jr_tpop(jfm);
                Motion__uset_next(this, ji(Motion__uget_next(this) + 1));
                jr_tpop(jfm);
                if jr_tv(jt(jnot((jx(jm_moving_0(this)) or_break jbody))), jfm) {
                    Motion__uset_speed(this, jd(0.0));
                    jr_tpop(jfm);
                }
            } else {
                Motion__uset_x(this, jd(jf(Motion__uget_x(this)) + jf(jd(jf(jd(jf(l_dx) * jf(l_travel))) / jf(l_remaining)))));
                jr_tpop(jfm);
                Motion__uset_y(this, jd(jf(Motion__uget_y(this)) + jf(jd(jf(jd(jf(l_dy) * jf(l_travel))) / jf(l_remaining)))));
                jr_tpop(jfm);
            }
            if jr_tv(jt(l_rotate), jfm) {
                l_heading: i64 = jd(jf(Math__s_toDegrees_1(Math__s_atan2_2(l_dy, l_dx))) + jf(l_offset));
                jr_tpop(jfm);
                l_angle: i64 = jl2d(jm_Angle_0((jx(jgetf_gdObject(l_actor)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_turn: i64 = Math__s_IEEEremainder_2(jd(jf(l_heading) - jf(l_angle)), jd(360.0));
                jr_tpop(jfm);
                l_maxTurn: i64 = jd(jf(l_rotationSpeed) * jf(l_dt));
                jr_tpop(jfm);
                jm_setAngle_2((jx(jgetf_gdObject(l_actor)) or_break jbody), jr_i16(Math__s_round_1(jd(jf(l_angle) + jf(jr_dmax(jd(-jf(l_maxTurn)), jr_dmin(l_maxTurn, l_turn)))))), l_actor);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_setPosition_3(l_actor, ji(Math__s_round_1(Motion__uget_x(this))), ji(Math__s_round_1(Motion__uget_y(this))), (jx(jm_getZP_0(l_actor)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(l_actor, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    }
    return 0;
}

