// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport org.allbinary.logic.io.file.FileSystem
// jimport java.lang.reflect.Array
// jimport java.text.NumberFormat
// jimport java.util.ArrayList
// jimport java.util.HashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDRichText
// jimport org.allbinary.game.layer.SoftJoystickInterface
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDUtil

// jclass GDInstructionOperands extends Object
// jfield GDInstructionOperands scene game state variables util arguments selection other context selected nearestNode instanceFilters pointerSource pointerSelection countLayers positionFilters pointOffsetX pointOffsetY
// jref GDInstructionOperands scene game state variables util arguments selection other context instanceFilters pointerSelection countLayers positionFilters
// jprivate GDInstructionOperands rectangleObjects_1
// jprivate GDInstructionOperands scope_1
// jprivate GDInstructionOperands variableText_2
// jprivate GDInstructionOperands rgbMean_1
// jprivate GDInstructionOperands hslToRgb_1
// jprivate GDInstructionOperands cameraLayer_1
// jprivate GDInstructionOperands objectText_2
// jprivate GDInstructionOperands choose_1
// jprivate GDInstructionOperands digits_2
// jprivate GDInstructionOperands groupCenter_2
// jprivate GDInstructionOperands betweenPositions_2
GDInstructionOperands__sinit: i64 = 0;
GDInstructionOperands__sv_RANKS_PER_SUIT: i64 = 0;
GDInstructionOperands__sget_RANKS_PER_SUIT :: proc() -> i64 { return 13; }
GDInstructionOperands__sset_RANKS_PER_SUIT :: proc(v: i64) -> i64 { if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } } GDInstructionOperands__sv_RANKS_PER_SUIT = v; return v; }
GDInstructionOperands__sv_SUITS: i64 = 0;
GDInstructionOperands__sget_SUITS :: proc() -> i64 { return 4; }
GDInstructionOperands__sset_SUITS :: proc(v: i64) -> i64 { if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } } GDInstructionOperands__sv_SUITS = v; return v; }
GDInstructionOperands__sv_GRID_NEIGHBORS: i64 = 0;
GDInstructionOperands__sget_GRID_NEIGHBORS :: proc() -> i64 { return jr_str("__Minesweeper.Neighbors"); }
GDInstructionOperands__sset_GRID_NEIGHBORS :: proc(v: i64) -> i64 { if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstructionOperands__sv_GRID_NEIGHBORS, v); return v; }
GDInstructionOperands__sv_NO_FILTERS: i64 = 0;
GDInstructionOperands__sget_NO_FILTERS :: proc() -> i64 { if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDInstructionOperands__sv_NO_FILTERS); }
GDInstructionOperands__sset_NO_FILTERS :: proc(v: i64) -> i64 { if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDInstructionOperands__sv_NO_FILTERS, v); return v; }
GDInstructionOperands__clinit :: proc() -> i64 {
    if GDInstructionOperands__sinit != 0 { return jr_classInitAgain(GDInstructionOperands__sinit, "org.allbinary.game.canvas.GDInstructionOperands"); }
    GDInstructionOperands__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    GDInstructionOperands__sv_RANKS_PER_SUIT = 13;
    jr_tpop(jfm);
    GDInstructionOperands__sv_SUITS = 4;
    jr_tpop(jfm);
    jr_sset(&GDInstructionOperands__sv_GRID_NEIGHBORS, jr_str("__Minesweeper.Neighbors"));
    jr_tpop(jfm);
    jr_sset(&GDInstructionOperands__sv_NO_FILTERS, jr_newArray(0));
    jr_tpop(jfm);
    if jexc != 0 { GDInstructionOperands__sinit = 2; }
    return 0;
}
GDInstructionOperands__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDInstructionOperands__uset_util(this, GDUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionOperands__uset_arguments(this, HashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionOperands__uset_selection(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionOperands__uset_other(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionOperands__uset_context(this, jr_newArrayR(0));
    jr_tpop(jfm);
    GDInstructionOperands__uset_nearestNode(this, (-1));
    jr_tpop(jfm);
    GDInstructionOperands__uset_instanceFilters(this, GDInstructionOperands__sget_NO_FILTERS());
    jr_tpop(jfm);
    GDInstructionOperands__uset_pointerSelection(this, jr_str(""));
    jr_tpop(jfm);
    GDInstructionOperands__uset_countLayers(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDInstructionOperands__uset_positionFilters(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDInstructionOperands__s_cardColor_1 :: proc(p_id: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_id: i64 = p_id;
    jfm := jr_enter();
        { return jr_ret((jr_str("Red") if jt(jb(jf(l_id) <= jf(jl2d(ji(ji(2 * GDInstructionOperands__sget_RANKS_PER_SUIT()) - 1))))) else jr_str("Black")), jfm); }
    return 0;
}
GDInstructionOperands__m_cardId_2 :: proc(this: i64, p_layer: i64, p_behavior: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    jfm := jr_enter();
    jbody: {
        l_path: i64 = jr_own(jr_concat(jr_concat(jr_str("__behavior."), l_behavior), jr_str(".CardId"))); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_path)) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_path), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_setCardId_3 :: proc(this: i64, p_layer: i64, p_behavior: i64, p_id: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_behavior: i64 = p_behavior;
    l_id: i64 = p_id;
    jfm := jr_enter();
    jbody: {
        jm_set_3(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(jr_concat(jr_str("__behavior."), l_behavior), jr_str(".CardId")), Double__s_valueOf_1(l_id));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionOperands__s_cardNumber_2 :: proc(p_id: i64, p_member: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_id: i64 = p_id;
    l_member: i64 = p_member;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_equals_1(jr_str("Value"), l_member)) or_break jbody)), jfm) {
            { return jr_tv(jr_drem(l_id, jl2d(GDInstructionOperands__sget_RANKS_PER_SUIT())), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("SuiteId"), l_member)) or_break jbody)), jfm) {
            { return jr_tv(Math__s_floor_1(jd(jf(l_id) / jf(jl2d(GDInstructionOperands__sget_RANKS_PER_SUIT())))), jfm); }
        }
        if jr_tv(jt((jx(jm_equals_1(jr_str("Id"), l_member)) or_break jbody)), jfm) {
            { return jr_tv(l_id, jfm); }
        }
        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unknown card property "), l_member)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionOperands__m_checkCard_4 :: proc(this: i64, p_layer: i64, p_type: i64, p_behavior: i64, p_expression: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_type: i64 = p_type;
    l_behavior: i64 = p_behavior;
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        l_id: i64 = jm_cardId_2(this, l_layer, l_behavior);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_endsWith_1(l_type, jr_str("::CheckColor"))) or_break jbody)), jfm) {
            { return jr_tv(jm_equals_1((jx(GDInstructionOperands__s_cardColor_1(l_id)) or_break jbody), (jx(jm_text_1(this, l_expression)) or_break jbody)), jfm); }
        }
        { return jr_tv(jb(jf((jx(GDInstructionOperands__s_cardNumber_2(l_id, (jx(jm_substring_1(l_type, ji((jx(jm_lastIndexOf_1(l_type, jr_str("::Check"))) or_break jbody) + 7))) or_break jbody))) or_break jbody)) == jf(jm_number_1(this, l_expression))), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_sourceLayer_1 :: proc(this: i64, p_candidates: i64) -> i64 {
    l_candidates: i64 = p_candidates;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(GDInstructionOperands__uget_pointerSource(this)), jfm) {
            if true {
                jiterable_1 := jr_own(l_candidates); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
                jiterator_1 := jr_own(jm_iterator_0(jiterable_1)); defer jr_ldrop(&jiterator_1); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_1), jfm) != 0 {
                    l_candidate: i64 = jr_own(jm_next_0(jiterator_1)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt((jx(jm_overPointer_3(GDInstructionOperands__uget_state(this), l_candidate, (jx(jm_MouseX_0(GDInstructionOperands__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstructionOperands__uget_util(this))) or_break jbody))) or_break jbody)), jfm) {
                    { return jr_ret(l_candidate, jfm); }
                }
                }
            }
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(GDInstructionOperands__uget_nearestNode(this) >= 0)) && jt((jx(jm_containsKey_1((jx(jgetf_nearestByNode(GDInstructionOperands__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstructionOperands__uget_nearestNode(this)))) or_break jbody)))), jfm) {
            l_nearest: i64 = jr_own(jm_get_1((jx(jgetf_nearestByNode(GDInstructionOperands__uget_state(this))) or_break jbody), Integer__s_valueOf_1(GDInstructionOperands__uget_nearestNode(this)))); defer jr_ldrop(&l_nearest);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_contains_1(l_candidates, l_nearest)) or_break jbody)), jfm) {
                { return jr_ret(l_nearest, jfm); }
            }
        }
        if jr_tv(jt(jb(jt(jb(GDInstructionOperands__uget_selected(this) < (jx(jm_size_0(GDInstructionOperands__uget_selection(this))) or_break jbody))) && jt((jx(jm_contains_1(l_candidates, (jx(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this))) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_ret(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this)), jfm); }
        }
        if true {
            jiterable_2 := jr_own(GDInstructionOperands__uget_context(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jindex_2: i64 = 0;
            for jindex_2 < jr_alen(jiterable_2) {
                l_candidate: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                jindex_2 += 1;
            if jr_tv(jt(jb(jt(jb(l_candidate != 0)) && jt((jx(jm_contains_1(l_candidates, l_candidate)) or_break jbody)))), jfm) {
                { return jr_ret(l_candidate, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_get_1(l_candidates, 0), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_addPositionFilter_5 :: proc(this: i64, p_target: i64, p_horizontal: i64, p_op: i64, p_threshold: i64, p_inverted: i64) -> i64 {
    l_target: i64 = p_target;
    l_horizontal: i64 = p_horizontal;
    l_op: i64 = p_op;
    l_threshold: i64 = p_threshold;
    l_inverted: i64 = p_inverted;
    jfm := jr_enter();
    jbody: {
        jm_add_1(GDInstructionOperands__uget_positionFilters(this), (jx(PositionFilter__new_5(l_target, l_horizontal, l_op, l_threshold, l_inverted)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionOperands__m_pickedCount_2 :: proc(this: i64, p_target: i64, p_candidates: i64) -> i64 {
    l_target: i64 = p_target;
    l_candidates: i64 = p_candidates;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_positionFilters(this))) or_break jbody)), jfm) {
            { return jr_tv(jm_size_0(l_candidates), jfm); }
        }
        l_count: i64 = 0;
        if true {
            jiterable_3 := jr_own(l_candidates); defer jr_ldrop(&jiterable_3); jr_tpop(jfm);
            jiterator_3 := jr_own(jm_iterator_0(jiterable_3)); defer jr_ldrop(&jiterator_3); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_3), jfm) != 0 {
                l_candidate: i64 = jr_own(jm_next_0(jiterator_3)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_picked: i64 = 1;
            if true {
                jiterable_4 := jr_own(GDInstructionOperands__uget_positionFilters(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                    l_filter: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_filter); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt((jx(jm_equals_1((jx(jgetf_target(l_filter)) or_break jbody), l_target)) or_break jbody)), jfm) {
                    l_position: i64 = jl2d((jm_X_0((jx(jgetf_gdObject(l_candidate)) or_break jbody)) if jt(jgetf_horizontal(l_filter)) else jm_Y_0((jx(jgetf_gdObject(l_candidate)) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jgetf_inverted(l_filter) == (jx(GDInstructionOperands__s_compare_3(l_position, jgetf_op(l_filter), (jx(jm_number_1(this, (jx(jgetf_threshold(l_filter)) or_break jbody))) or_break jbody))) or_break jbody))), jfm) {
                        l_picked = 0;
                        jr_tpop(jfm);
                        { break; }
                    }
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_picked), jfm) {
                l_count = ji(l_count + 1);
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(l_count, jfm); }
    }
    return 0;
}
GDInstructionOperands__m_countInstances_2 :: proc(this: i64, p_target: i64, p_picked: i64) -> i64 {
    l_target: i64 = p_target;
    l_picked: i64 = p_picked;
    jfm := jr_enter();
        if jr_tv(jt(l_picked), jfm) {
            jm_collect_2(this, l_target, GDInstructionOperands__uget_countLayers(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_collectScene_2(this, l_target, GDInstructionOperands__uget_countLayers(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv((jm_pickedCount_2(this, l_target, GDInstructionOperands__uget_countLayers(this)) if jt(l_picked) else jm_size_0(GDInstructionOperands__uget_countLayers(this))), jfm); }
    return 0;
}
GDInstructionOperands__init_2 :: proc(this: i64, p_scene: i64, p_game: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_game: i64 = p_game;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDInstructionOperands__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDInstructionOperands__uset_scene(this, l_scene);
        jr_tpop(jfm);
        GDInstructionOperands__uset_game(this, l_game);
        jr_tpop(jfm);
        GDInstructionOperands__uset_state(this, (jx(jgetf_instructions(l_scene)) or_break jbody));
        jr_tpop(jfm);
        GDInstructionOperands__uset_variables(this, (jx(jgetf_variables(GDInstructionOperands__uget_state(this))) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDInstructionOperands__new_2 :: proc(p_scene: i64, p_game: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDInstructionOperands, jsize_GDInstructionOperands);
    GDInstructionOperands__init_2(this, p_scene, p_game);
    if jexc != 0 { return 0; }
    return this;
}
GDInstructionOperands__m_collect_2 :: proc(this: i64, p_name: i64, p_list: i64) -> i64 {
    l_name: i64 = p_name;
    l_list: i64 = p_list;
    jfm := jr_enter();
    jbody: {
        jm_collectScene_2(this, l_name, l_list);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDInstructionOperands__uget_pointerSelection(this))) or_break jbody))) && jt((jx(jm_equals_1(GDInstructionOperands__uget_pointerSelection(this), l_name)) or_break jbody)))), jfm) {
            if true {
                l_n: i64 = ji(jm_size_0(l_list) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_5 := true;
                for {
                    if !jfirst_5 {
                        l_n = ji(l_n - 1); jr_tpop(jfm);
                    }
                    jfirst_5 = false;
                    if !jr_tv(jt(jb(l_n >= 0)), jfm) { break; }
                if jr_tv(jt(jnot((jx(jm_overPointer_3(GDInstructionOperands__uget_state(this), (jx(jm_get_1(l_list, l_n)) or_break jbody), (jx(jm_MouseX_0(GDInstructionOperands__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstructionOperands__uget_util(this))) or_break jbody))) or_break jbody))), jfm) {
                    jm_removeAt_1(l_list, l_n);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
        }
        if true {
            jiterable_6 := jr_own(GDInstructionOperands__uget_instanceFilters(this)); defer jr_ldrop(&jiterable_6); jr_tpop(jfm);
            jindex_6: i64 = 0;
            for jindex_6 < jr_alen(jiterable_6) {
                l_node: i64 = jr_aget(jiterable_6, jindex_6); jr_tpop(jfm);
                jindex_6 += 1;
            jm_restrict_1((jx(jm_picks_1(GDInstructionOperands__uget_state(this), l_node)) or_break jbody), l_list);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionOperands__m_copyGridFields_3 :: proc(this: i64, p_source: i64, p_target: i64, p_fields: i64) -> i64 {
    l_source: i64 = p_source;
    l_target: i64 = p_target;
    l_fields: i64 = p_fields;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_source == 0)) || jt(jb(l_target == 0)))) || jt((jx(jm_isDestroyed_0(l_source)) or_break jbody)))) || jt((jx(jm_isDestroyed_0(l_target)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if true {
            jiterable_7 := jr_own(l_fields); defer jr_ldrop(&jiterable_7); jr_tpop(jfm);
            jindex_7: i64 = 0;
            for jindex_7 < jr_alen(jiterable_7) {
                l_field: i64 = jr_own(jr_aget(jiterable_7, jindex_7)); defer jr_ldrop(&l_field); jr_tpop(jfm);
                jindex_7 += 1;
            if jr_tv(jt(jnot((jx(jm_equals_1(jgetf_name(jgetf_gdObject(l_source)), (jx(jr_aget(l_field, 0)) or_break jbody))) or_break jbody))), jfm) {
                { continue; }
            }
            l_path: i64 = jr_own(jr_aget(l_field, 1)); defer jr_ldrop(&l_path);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_value: i64 = jr_own((jm_get_2(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_source)) or_break jbody), l_path) if jt(jm_has_2(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_source)) or_break jbody), l_path)) else jr_aget(l_field, 2))); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_target)) or_break jbody), l_path, l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDInstructionOperands__m_collectScene_2 :: proc(this: i64, p_name: i64, p_list: i64) -> i64 {
    l_name: i64 = p_name;
    l_list: i64 = p_list;
    jfm := jr_enter();
    jbody: {
        jm_clear_0(l_list);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_releasedGroups(GDInstructionOperands__uget_state(this))) or_break jbody), l_name)) or_break jbody)), jfm) {
            l_picked: i64 = jr_own(jm_get_1((jx(jgetf_releasedGroups(GDInstructionOperands__uget_state(this))) or_break jbody), l_name)); defer jr_ldrop(&l_picked);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_picked)) or_break jbody))), jfm) {
                jm_add_1(l_list, l_picked);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        jm_collect_3(GDInstructionOperands__uget_variables(this), GDInstructionOperands__uget_scene(this), l_name, l_list);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_list)) or_break jbody)), jfm) {
            jm_collect_3(GDInstructionOperands__uget_variables(this), GDInstructionOperands__uget_game(this), l_name, l_list);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionOperands__m_owner_1 :: proc(this: i64, p_path: i64) -> i64 {
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        l_dot: i64 = String__m_indexOfChar_1(l_path, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bracket: i64 = String__m_indexOfChar_1(l_path, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_end: i64 = (l_dot if jt(jb(l_bracket < 0)) else (l_bracket if jt(jb(l_dot < 0)) else jr_lmin(l_dot, l_bracket)));
        jr_tpop(jfm);
        l_root: i64 = jr_own((l_path if jt(jb(l_end < 0)) else jm_substring_2(l_path, 0, l_end))); defer jr_ldrop(&l_root);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), GDInstructionOperands__uget_scene(this), l_root)) or_break jbody))) && jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), GDInstructionOperands__uget_game(this), l_root)) or_break jbody)))), jfm) {
            { return jr_ret(GDInstructionOperands__uget_game(this), jfm); }
        }
        { return jr_ret(GDInstructionOperands__uget_scene(this), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_unquote_1 :: proc(p_value: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb((jx(jm_length_0(l_value)) or_break jbody) >= 2)) && jt((jx(jm_startsWith_1(l_value, jr_str("\""))) or_break jbody)))) && jt((jx(jm_endsWith_1(l_value, jr_str("\""))) or_break jbody)))), jfm) {
            l_literal: i64 = jr_own(jm_substring_2(l_value, 1, ji((jx(jm_length_0(l_value)) or_break jbody) - 1))); defer jr_ldrop(&l_literal);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb((jx(String__m_indexOfChar_1(l_literal, 92)) or_break jbody) < 0)), jfm) {
                { return jr_ret(l_literal, jfm); }
            }
            l_text: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_text);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_literal)) or_break jbody))), jfm) { break; }
                l_ch: i64 = jm_charAt_1(l_literal, l_i);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_ch == 92)) && jt(jb(ji(l_i + 1) < (jx(jm_length_0(l_literal)) or_break jbody))))), jfm) {
                    l_escaped: i64 = jm_charAt_1(l_literal, jr_preinc(&l_i));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(l_escaped != 92)) && jt(jb(l_escaped != 34)))), jfm) {
                        jm_append_1(l_text, jr_strOfChar(92));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    jm_append_1(l_text, jr_strOfChar(l_escaped));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_append_1(l_text, jr_strOfChar(l_ch));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            { return jr_ret(jm_toString_0(l_text), jfm); }
        }
        { return jr_ret(l_value, jfm); }
    }
    return 0;
}
GDInstructionOperands__s_compare_3 :: proc(p_left: i64, p_op: i64, p_right: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_left: i64 = p_left;
    l_op: i64 = p_op;
    l_right: i64 = p_right;
    jfm := jr_enter();
        jsw_9: {
            jswitch_9 := jr_own(l_op); defer jr_ldrop(&jswitch_9); jr_tpop(jfm);
            if jr_seq(jswitch_9, jr_str("=")) || jr_seq(jswitch_9, jr_str("==")) {
                { return jr_tv(jb(jf(l_left) == jf(l_right)), jfm); }
            } else if jr_seq(jswitch_9, jr_str("!=")) || jr_seq(jswitch_9, jr_str("<>")) {
                { return jr_tv(jb(jf(l_left) != jf(l_right)), jfm); }
            } else if jr_seq(jswitch_9, jr_str("<")) {
                { return jr_tv(jb(jf(l_left) < jf(l_right)), jfm); }
            } else if jr_seq(jswitch_9, jr_str("<=")) {
                { return jr_tv(jb(jf(l_left) <= jf(l_right)), jfm); }
            } else if jr_seq(jswitch_9, jr_str(">")) {
                { return jr_tv(jb(jf(l_left) > jf(l_right)), jfm); }
            } else if jr_seq(jswitch_9, jr_str(">=")) {
                { return jr_tv(jb(jf(l_left) >= jf(l_right)), jfm); }
            } else {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Comparison "), l_op)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDInstructionOperands__m_expressionProperty_2 :: proc(this: i64, p_anyType: i64, p_name: i64) -> i64 {
    l_anyType: i64 = p_anyType;
    l_name: i64 = p_name;
    jfm := jr_enter();
        { return jr_tv(GDInstructionOperands__s_property_2(l_anyType, l_name), jfm); }
    return 0;
}
GDInstructionOperands__s_halfExtent_2 :: proc(p_anyType: i64, p_horizontal: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_anyType: i64 = p_anyType;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
        l_width: i64 = jl2d((jgetf_width(l_anyType) if jt(l_horizontal) else jgetf_height(l_anyType)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = jl2d((jgetf_height(l_anyType) if jt(l_horizontal) else jgetf_width(l_anyType)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_angle: i64 = jirem(jm_Angle_0(l_anyType), 180);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_angle == 0)), jfm) {
            { return jr_tv(jd(jf(l_width) * jf(jd(0.5))), jfm); }
        }
        if jr_tv(jt(jb(jr_iabs(l_angle) == 90)), jfm) {
            { return jr_tv(jd(jf(l_height) * jf(jd(0.5))), jfm); }
        }
        l_radians: i64 = Math__s_toRadians_1(jl2d(l_angle));
        jr_tpop(jfm);
        { return jr_tv(jd(jf((jd(jf(jd(jf(jr_dabs(Math__s_cos_1(l_radians))) * jf(l_width))) + jf(jd(jf(jr_dabs(Math__s_sin_1(l_radians))) * jf(l_height)))))) * jf(jd(0.5))), jfm); }
    return 0;
}
GDInstructionOperands__s_edgeCoordinate_2 :: proc(p_layer: i64, p_side: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_layer: i64 = p_layer;
    l_side: i64 = p_side;
    jfm := jr_enter();
    jbody: {
        l_horizontal: i64 = jb(jt((jx(jm_equals_1(jr_str("BoundingBoxLeft"), l_side)) or_break jbody)) || jt(jm_equals_1(jr_str("BoundingBoxRight"), l_side)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jd(jf((jx(GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_layer)) or_break jbody), l_side)) or_break jbody)) - jf(jl2d(((jm_spriteOriginX_0(l_layer) if jt(l_horizontal) else jm_spriteOriginY_0(l_layer)))))), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_movingCenter_2 :: proc(p_layer: i64, p_horizontal: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_layer: i64 = p_layer;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_origin: i64 = (jm_spriteOriginX_0(l_layer) if jt(l_horizontal) else jm_spriteOriginY_0(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_origin == 0)), jfm) {
            { return jr_tv(GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_layer)) or_break jbody), (jr_str("BoundingBoxCenterX") if jt(l_horizontal) else jr_str("BoundingBoxCenterY"))), jfm); }
        }
        { return jr_tv(jd(jf(((jd(jf(jl2d(jm_X_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) + jf(jd(jf(jl2d(jgetf_width(jgetf_gdObject(l_layer)))) * jf(jd(0.5))))) if jt(l_horizontal) else jd(jf(jl2d(jm_Y_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) + jf(jd(jf(jl2d(jgetf_height(jgetf_gdObject(l_layer)))) * jf(jd(0.5)))))))) - jf(jl2d(l_origin))), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_distanceToClosestEdge_2 :: proc(p_center: i64, p_moving: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_center: i64 = p_center;
    l_moving: i64 = p_moving;
    jfm := jr_enter();
        l_x: i64 = GDInstructionOperands__s_movingCenter_2(l_moving, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = GDInstructionOperands__s_movingCenter_2(l_moving, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_left: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxLeft"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_right: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxRight"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_top: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxTop"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_bottom: i64 = GDInstructionOperands__s_edgeCoordinate_2(l_center, jr_str("BoundingBoxBottom"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jf(l_x) >= jf(l_left))) && jt(jb(jf(l_x) <= jf(l_right))))) && jt(jb(jf(l_y) >= jf(l_top))))) && jt(jb(jf(l_y) <= jf(l_bottom))))), jfm) {
            { return jr_tv(jr_dmin(jr_dmin(jd(jf(l_x) - jf(l_left)), jd(jf(l_right) - jf(l_x))), jr_dmin(jd(jf(l_y) - jf(l_top)), jd(jf(l_bottom) - jf(l_y)))), jfm); }
        }
        { return jr_tv(Math__s_hypot_2(jd(jf(l_x) - jf(jr_dmax(l_left, jr_dmin(l_right, l_x)))), jd(jf(l_y) - jf(jr_dmax(l_top, jr_dmin(l_bottom, l_y))))), jfm); }
    return 0;
}
GDInstructionOperands__m_rectangleObjects_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_name)) or_break jbody)), jcid_GDGameLayer))), jfm) {
            jm_clear_0(GDInstructionOperands__uget_other(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_add_1(GDInstructionOperands__uget_other(this), (jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_name)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jm_collect_2(this, l_name, GDInstructionOperands__uget_other(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDInstructionOperands__s_property_2 :: proc(p_anyType: i64, p_name: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_anyType: i64 = p_anyType;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        jsw_10: {
            jswitch_10 := jr_own(l_name); defer jr_ldrop(&jswitch_10); jr_tpop(jfm);
            if jr_seq(jswitch_10, jr_str("Opacity")) {
                { return jr_tv(jgetf_opacity(l_anyType), jfm); }
            } else if jr_seq(jswitch_10, jr_str("CurrentTime")) {
                { return jr_tv(jm_time_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Duration")) {
                { return jr_tv(jm_duration_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Volume")) {
                { return jr_tv(jm_volume_0((jx(jgetf_video(l_anyType)) or_break jbody)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("PlaybackSpeed")) {
                { return jd(1.0); }
            } else if jr_seq(jswitch_10, jr_str("Width")) {
                { return jr_tv(jl2d(jgetf_width(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Height")) {
                { return jr_tv(jl2d(jgetf_height(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("X")) {
                { return jr_tv(jl2d(jm_X_0(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Y")) {
                { return jr_tv(jl2d(jm_Y_0(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("BoundingBoxLeft")) {
                { return jr_tv(jd(jf(jd(jf(jl2d(jm_X_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_width(l_anyType))) or_break jbody)) * jf(jd(0.5)))))) - jf(GDInstructionOperands__s_halfExtent_2(l_anyType, 1))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("BoundingBoxTop")) {
                { return jr_tv(jd(jf(jd(jf(jl2d(jm_Y_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_height(l_anyType))) or_break jbody)) * jf(jd(0.5)))))) - jf(GDInstructionOperands__s_halfExtent_2(l_anyType, 0))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("CenterX")) || jr_seq(jswitch_10, jr_str("BoundingBoxCenterX")) {
                { return jr_tv(jd(jf(jl2d(jm_X_0(l_anyType))) + jf(jd(jf(jl2d(jgetf_width(l_anyType))) * jf((jd(jf(jd(0.5)) - jf(jgetf_maskAnchorX(l_anyType)))))))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("CenterY")) || jr_seq(jswitch_10, jr_str("BoundingBoxCenterY")) {
                { return jr_tv(jd(jf(jl2d(jm_Y_0(l_anyType))) + jf(jd(jf(jl2d(jgetf_height(l_anyType))) * jf((jd(jf(jd(0.5)) - jf(jgetf_maskAnchorY(l_anyType)))))))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("BoundingBoxRight")) {
                { return jr_tv(jd(jf(jd(jf(jl2d(jm_X_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_width(l_anyType))) or_break jbody)) * jf(jd(0.5)))))) + jf(GDInstructionOperands__s_halfExtent_2(l_anyType, 1))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("BoundingBoxBottom")) {
                { return jr_tv(jd(jf(jd(jf(jl2d(jm_Y_0(l_anyType))) + jf(jd(jf((jx(jl2d(jgetf_height(l_anyType))) or_break jbody)) * jf(jd(0.5)))))) + jf(GDInstructionOperands__s_halfExtent_2(l_anyType, 0))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Animation")) {
                { return jr_tv(jl2d(jgetf_animation(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("AnimationSpeedScale")) {
                { return jr_tv(jgetf_timeScale(l_anyType), jfm); }
            } else if jr_seq(jswitch_10, jr_str("SpineObject::Animation")) || jr_seq(jswitch_10, jr_str("SpineObject::SpineObject::Animation")) {
                { return jr_tv(jgetf_animationMixingDuration(l_anyType), jfm); }
            } else if jr_seq(jswitch_10, jr_str("ZOrder")) {
                { return jr_tv(jl2d(ji(jgetf_zOrder(l_anyType) - jgetf_placementDepthBase(l_anyType))), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Direction")) {
                { return jr_tv(jl2d(jm_directionOrAngle_0(l_anyType)), jfm); }
            } else if jr_seq(jswitch_10, jr_str("ScaleX")) {
                { return jr_tv(jgetf_scaleX(l_anyType), jfm); }
            } else if jr_seq(jswitch_10, jr_str("ScaleY")) {
                { return jr_tv(jgetf_scaleY(l_anyType), jfm); }
            } else if jr_seq(jswitch_10, jr_str("Angle")) {
                { return jr_tv(jl2d(jm_Angle_0(l_anyType)), jfm); }
            } else {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Object property "), l_name)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDInstructionOperands__s_operator_2 :: proc(p_expression: i64, p_operators: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_expression: i64 = p_expression;
    l_operators: i64 = p_operators;
    jfm := jr_enter();
    jbody: {
        l_depth: i64 = 0;
        l_last: i64 = (-1);
        l_quoted: i64 = 0;
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_11 := true;
            for {
                if !jfirst_11 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_11 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_length_0(l_expression)) or_break jbody))), jfm) { break; }
            l_ch: i64 = jm_charAt_1(l_expression, l_i);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(l_quoted) && jt(jb(l_ch == 92)))), jfm) {
                l_i = ji(l_i + 1);
                { continue; }
            }
            if jr_tv(jt(jb(l_ch == 34)), jfm) {
                l_quoted = jnot(l_quoted);
                jr_tpop(jfm);
            }
            if jr_tv(jt(l_quoted), jfm) {
                { continue; }
            }
            if jr_tv(jt(jb(jt(jb(l_ch == 40)) || jt(jb(l_ch == 91)))), jfm) {
                l_depth = ji(l_depth + 1);
            }
            if jr_tv(jt(jb(jt(jb(l_ch == 41)) || jt(jb(l_ch == 93)))), jfm) {
                l_depth = ji(l_depth - 1);
            }
            if jr_tv(jt(jb(l_depth < 0)), jfm) {
                jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unbalanced expression "), l_expression)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(l_depth == 0)) && jt(jb((jx(String__m_indexOfChar_1(l_operators, l_ch)) or_break jbody) >= 0)))), jfm) {
                l_previous: i64 = ji(l_i - 1);
                jr_tpop(jfm);
                for jr_tv(jt(jb(jt(jb(l_previous >= 0)) && jt((jx(Character__s_isWhitespace_1((jx(jm_charAt_1(l_expression, l_previous)) or_break jbody))) or_break jbody)))), jfm) {
                    l_previous = ji(l_previous - 1);
                }
                if jr_tv(jt(jb(jt(jb(l_previous < 0)) || jt(jb((jx(String__m_indexOfChar_1(jr_str("+-*/("), (jx(jm_charAt_1(l_expression, l_previous)) or_break jbody))) or_break jbody) >= 0)))), jfm) {
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_previous > 0)) && jt(jb((jx(String__m_indexOfChar_1(jr_str("eE"), (jx(jm_charAt_1(l_expression, l_previous)) or_break jbody))) or_break jbody) >= 0)))) && jt((jx(Character__s_isDigit_1((jx(jm_charAt_1(l_expression, ji(l_previous - 1))) or_break jbody))) or_break jbody)))) && jt((jb(jt(jb(l_ch == 43)) || jt(jb(l_ch == 45))))))), jfm) {
                    { continue; }
                }
                l_last = l_i;
                jr_tpop(jfm);
            }
            }
        }
        if jr_tv(jt(jb(jt(jb(l_depth != 0)) || jt(l_quoted))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unbalanced expression "), l_expression)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_tv(l_last, jfm); }
    }
    return 0;
}
GDInstructionOperands__s_term_1 :: proc(p_value: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_term: i64 = jr_own(jm_trim_0(l_value)); defer jr_ldrop(&l_term);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(l_term, jr_str("this.gdUtil."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_term, (jx(jm_length_0(jr_str("this.gdUtil."))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_term, jr_str("gdUtil."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_term, (jx(jm_length_0(jr_str("gdUtil."))) or_break jbody)), jfm); }
        }
        { return jr_ret(l_term, jfm); }
    }
    return 0;
}
GDInstructionOperands__s_path_1 :: proc(p_value: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_name: i64 = jr_own(jm_trim_0(l_value)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, jr_str("this.globals."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_name, (jx(jm_length_0(jr_str("this.globals."))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, jr_str("this.gameGlobals."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_name, (jx(jm_length_0(jr_str("this.gameGlobals."))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, jr_str("globals."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_name, (jx(jm_length_0(jr_str("globals."))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, jr_str("gameGlobals."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_name, (jx(jm_length_0(jr_str("gameGlobals."))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_name, jr_str("this."))) or_break jbody)), jfm) {
            { return jr_ret(jm_substring_1(l_name, (jx(jm_length_0(jr_str("this."))) or_break jbody)), jfm); }
        }
        { return jr_ret(l_name, jfm); }
    }
    return 0;
}
GDInstructionOperands__m_scope_1 :: proc(this: i64, p_expression: i64) -> i64 {
    l_expression: i64 = p_expression;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_expression, jr_str("this.gameGlobals."))) or_break jbody)) || jt((jx(jm_startsWith_1(l_expression, jr_str("gameGlobals."))) or_break jbody)))), jfm) {
            { return jr_ret(GDInstructionOperands__uget_game(this), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_expression, jr_str("this."))) or_break jbody)) || jt((jx(jm_startsWith_1(l_expression, jr_str("globals."))) or_break jbody)))), jfm) {
            { return jr_ret(GDInstructionOperands__uget_scene(this), jfm); }
        }
        { return jr_ret(jm_owner_1(this, l_expression), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_stringValue_1 :: proc(p_value: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Number))), jfm) {
            l_number: i64 = jr_own(l_value); defer jr_ldrop(&l_number);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf((jx(jm_doubleValue_0(l_number)) or_break jbody)) == jf((jx(jl2d(jm_longValue_0(l_number))) or_break jbody)))), jfm) {
                { return jr_ret(jr_strOfLong((jx(jm_longValue_0(l_number)) or_break jbody)), jfm); }
            }
        }
        { return jr_ret(jr_strOf(l_value), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_variableText_2 :: proc(this: i64, p_owner: i64, p_path: i64) -> i64 {
    l_owner: i64 = p_owner;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        l_open: i64 = String__m_indexOfChar_1(l_path, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_open > 0)) && jt((jx(jm_endsWith_1(l_path, jr_str("]"))) or_break jbody)))) && jt(jnot((jx(jm_contains_1(l_path, jr_str("]["))) or_break jbody))))), jfm) {
            l_base: i64 = jr_own(jm_substring_2(l_path, 0, l_open)); defer jr_ldrop(&l_base);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_owner, l_base)) or_break jbody)), jfm) {
                l_array: i64 = jr_own(jm_get_2(GDInstructionOperands__uget_variables(this), l_owner, l_base)); defer jr_ldrop(&l_array);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isArray_0((jx(Object__m_getClass_0(l_array)) or_break jbody))) or_break jbody)), jfm) {
                    l_index: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_path, ji(l_open + 1), ji((jx(jm_length_0(l_path)) or_break jbody) - 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(l_index < 0)) || jt(jb(l_index >= (jx(Array__s_getLength_1(l_array)) or_break jbody))))), jfm) {
                        { return jr_ret(jr_str(""), jfm); }
                    }
                    { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(Array__s_get_2(l_array, l_index)) or_break jbody)), jfm); }
                }
            }
        }
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_owner, l_path)) or_break jbody))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(jm_get_2(GDInstructionOperands__uget_variables(this), l_owner, l_path)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_channel_4 :: proc(p_hue: i64, p_saturation: i64, p_lightness: i64, p_offset: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_hue: i64 = p_hue;
    l_saturation: i64 = p_saturation;
    l_lightness: i64 = p_lightness;
    l_offset: i64 = p_offset;
    jfm := jr_enter();
        l_k: i64 = jr_drem((jd(jf(jl2d(l_offset)) + jf(jd(jf(l_hue) / jf(jd(30.0)))))), jd(12.0));
        jr_tpop(jfm);
        l_amplitude: i64 = jd(jf(l_saturation) * jf(jr_dmin(l_lightness, jd(jf(jd(1.0)) - jf(l_lightness)))));
        jr_tpop(jfm);
        l_factor: i64 = jr_dmax(jl2d((-1)), jr_dmin(jd(1.0), jr_dmin(jd(jf(l_k) - jf(jd(3.0))), jd(jf(jd(9.0)) - jf(l_k)))));
        jr_tpop(jfm);
        { return jr_tv(ji(Math__s_round_1(jd(jf(jd(255.0)) * jf((jd(jf(l_lightness) - jf(jd(jf(l_amplitude) * jf(l_factor))))))))), jfm); }
    return 0;
}
GDInstructionOperands__m_rgbMean_1 :: proc(this: i64, p_arguments: i64) -> i64 {
    l_arguments: i64 = p_arguments;
    jfm := jr_enter();
    jbody: {
        l_last: i64 = GDInstructionOperands__s_operator_2(l_arguments, jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arguments, 0, l_last)) or_break jbody), jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_low: i64 = GDRichText__s_rgb_1((jx(jm_text_1(this, (jx(jm_substring_2(l_arguments, 0, l_first)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_high: i64 = GDRichText__s_rgb_1((jx(jm_text_1(this, (jx(jm_substring_2(l_arguments, ji(l_first + 1), l_last)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_ratio: i64 = jm_number_1(this, (jx(jm_substring_1(l_arguments, ji(l_last + 1))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_color: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_color);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_shift: i64 = 16; jr_tpop(jfm);
            jfirst_13 := true;
            for {
                if !jfirst_13 {
                    l_shift = ji(l_shift - 8); jr_tpop(jfm);
                }
                jfirst_13 = false;
                if !jr_tv(jt(jb(l_shift >= 0)), jfm) { break; }
            if jr_tv(jt(jb(l_shift < 16)), jfm) {
                jm_append_1(l_color, jr_strOfChar(59));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_a: i64 = ((jiushr(l_low, l_shift)) & 255);
            jr_tpop(jfm);
            l_b: i64 = ((jiushr(l_high, l_shift)) & 255);
            jr_tpop(jfm);
            jm_append_1(l_color, jr_strOfLong(jr_lmax(0, jr_lmin(255, ji(Math__s_round_1(jd(jf(jl2d(l_a)) + jf(jd(jf(l_ratio) * jf(jl2d((ji(l_b - l_a)))))))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        { return jr_ret(jm_toString_0(l_color), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_hslToRgb_1 :: proc(this: i64, p_arguments: i64) -> i64 {
    l_arguments: i64 = p_arguments;
    jfm := jr_enter();
    jbody: {
        l_last: i64 = GDInstructionOperands__s_operator_2(l_arguments, jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_last <= 0)), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Expected HSL components")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_first: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arguments, 0, l_last)) or_break jbody), jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_first <= 0)) || jt(jb((jx(GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arguments, 0, l_first)) or_break jbody), jr_str(","))) or_break jbody) >= 0)))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Expected three HSL components")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_hue: i64 = jr_drem((jd(jf(jr_drem(jm_number_1(this, (jx(jm_substring_2(l_arguments, 0, l_first)) or_break jbody)), jd(360.0))) + jf(jd(360.0)))), jd(360.0));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_saturation: i64 = jd(jf(jr_dmax(jd(0.0), jr_dmin(jd(100.0), jm_number_1(this, (jx(jm_substring_2(l_arguments, ji(l_first + 1), l_last)) or_break jbody))))) / jf(jd(100.0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_lightness: i64 = jd(jf(jr_dmax(jd(0.0), jr_dmin(jd(100.0), jm_number_1(this, (jx(jm_substring_1(l_arguments, ji(l_last + 1))) or_break jbody))))) / jf(jd(100.0)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jr_concat(jr_concat(jr_concat(jr_concat(jr_strOfLong((jx(GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 0)) or_break jbody)), jr_str(";")), jr_strOfLong((jx(GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 8)) or_break jbody))), jr_str(";")), jr_strOfLong(GDInstructionOperands__s_channel_4(l_hue, l_saturation, l_lightness, 4))), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_cameraLayer_1 :: proc(this: i64, p_arguments: i64) -> i64 {
    l_arguments: i64 = p_arguments;
    jfm := jr_enter();
    jbody: {
        l_comma: i64 = GDInstructionOperands__s_operator_2(l_arguments, jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_text_1(this, (l_arguments if jt(jb(l_comma < 0)) else (jx(jm_substring_2(l_arguments, 0, l_comma)) or_break jbody))), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_structurePath_1 :: proc(this: i64, p_raw: i64) -> i64 {
    l_raw: i64 = p_raw;
    jfm := jr_enter();
    jbody: {
        l_path: i64 = jr_own(GDInstructionOperands__s_path_1(l_raw)); defer jr_ldrop(&l_path);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_result: i64 = jr_own(StringBuilder__new_0()); defer jr_ldrop(&l_result);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_start: i64 = 0;
        l_open: i64 = String__m_indexOfChar_1(l_path, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        for jr_tv(jt(jb(l_open >= 0)), jfm) {
            l_end: i64 = String__m_indexOfChar_2(l_path, 93, l_open);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_end == (-1))), jfm) {
                { return jr_ret(l_path, jfm); }
            }
            l_identifier: i64 = jr_own(jm_substring_2(l_path, ji(l_open + 1), l_end)); defer jr_ldrop(&l_identifier);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_base: i64 = jr_own(jm_substring_2(l_path, 0, l_open)); defer jr_ldrop(&l_base);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_arrayOwner: i64 = jr_own(jm_owner_1(this, l_base)); defer jr_ldrop(&l_arrayOwner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jb(l_start == 0)) && jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_arrayOwner, l_base)) or_break jbody)))) && jt((jx(jm_isArray_0((jx(Object__m_getClass_0((jx(jm_get_2(GDInstructionOperands__uget_variables(this), l_arrayOwner, l_base)) or_break jbody))) or_break jbody))) or_break jbody)))), jfm) {
                jm_append_1((jx(jm_append_1((jx(jm_append_1(l_result, l_base)) or_break jbody), jr_strOfChar(46))) or_break jbody), jr_strOfLong(jr_d2i((jx(jm_number_1(this, l_identifier)) or_break jbody))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt(jb((jx(String__m_indexOfChar_1(l_identifier, 46)) or_break jbody) > 0)) && jt(jnot((jx(jm_startsWith_1(l_identifier, jr_str("\""))) or_break jbody))))), jfm) {
                jm_append_1((jx(jm_append_1((jx(jm_append_3(l_result, l_path, l_start, l_open)) or_break jbody), jr_strOfChar(46))) or_break jbody), (jx(jm_text_1(this, l_identifier)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt((jx(jm_containsKey_1(GDInstructionOperands__uget_arguments(this), l_identifier)) or_break jbody)), jfm) {
                jm_append_1((jx(jm_append_1((jx(jm_append_3(l_result, l_path, l_start, l_open)) or_break jbody), jr_strOfChar(46))) or_break jbody), (jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_identifier)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_identifier, jr_str("\""))) or_break jbody)) || jt((jx(jm_endsWith_1(l_identifier, jr_str(")"))) or_break jbody)))), jfm) {
                jm_append_1((jx(jm_append_1((jx(jm_append_3(l_result, l_path, l_start, l_open)) or_break jbody), jr_strOfChar(46))) or_break jbody), (jx(jm_text_1(this, l_identifier)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_append_1((jx(jm_append_1((jx(jm_append_3(l_result, l_path, l_start, l_open)) or_break jbody), jr_strOfChar(46))) or_break jbody), l_identifier);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_start = ji(l_end + 1);
            jr_tpop(jfm);
            l_open = String__m_indexOfChar_2(l_path, 91, l_start);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_toString_0((jx(jm_append_1(l_result, (jx(jm_substring_1(l_path, l_start)) or_break jbody))) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_objectText_2 :: proc(this: i64, p_name: i64, p_field: i64) -> i64 {
    l_name: i64 = p_name;
    l_field: i64 = p_field;
    jfm := jr_enter();
    jbody: {
        jm_collect_2(this, l_name, GDInstructionOperands__uget_other(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        l_owner: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_owner);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret((jm_variableText_2(this, l_owner, l_field) if jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_owner, l_field)) or_break jbody)) else jr_str("")), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_choose_1 :: proc(this: i64, p_argument: i64) -> i64 {
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        l_choices: i64 = jr_own(jm_split_2((jx(jm_text_1(this, l_argument)) or_break jbody), jr_str(","), (-1))); defer jr_ldrop(&l_choices);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jr_aget(l_choices, jm_Random_1(GDInstructionOperands__uget_util(this), ji((jx(jr_alen(l_choices)) or_break jbody) - 1))), jfm); }
    }
    return 0;
}
GDInstructionOperands__s_parseChoice_1 :: proc(p_raw: i64) -> i64 {
    if GDInstructionOperands__sinit != 1 { GDInstructionOperands__clinit(); if jexc != 0 { return 0; } }
    l_raw: i64 = p_raw;
    jfm := jr_enter();
    jbody: {
        l_value: i64 = jr_own(jm_trim_0(l_raw)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_index: i64 = (1 if jt(jb(jt((jx(jm_startsWith_1(l_value, jr_str("+"))) or_break jbody)) || jt(jm_startsWith_1(l_value, jr_str("-"))))) else 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_start: i64 = l_index;
        for jr_tv(jt(jb(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) >= 48)))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) <= 57)))), jfm) {
            l_index = ji(l_index + 1);
        }
        l_digits: i64 = ji(l_index - l_start);
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) == 46)))), jfm) {
            l_index = ji(l_index + 1);
            for jr_tv(jt(jb(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) >= 48)))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) <= 57)))), jfm) {
                l_index = ji(l_index + 1);
                l_digits = ji(l_digits + 1);
            }
        }
        if jr_tv(jt(jb(l_digits == 0)), jfm) {
            { return jr_tv(Double__sget_NaN(), jfm); }
        }
        if jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt((jb(jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) == 69)) || jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) == 101))))))), jfm) {
            l_exp: i64 = jr_postinc(&l_index);
            if jr_tv(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt((jb(jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) == 45)) || jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) == 43))))))), jfm) {
                l_index = ji(l_index + 1);
            }
            l_after: i64 = l_index;
            for jr_tv(jt(jb(jt(jb(jt(jb(l_index < (jx(jm_length_0(l_value)) or_break jbody))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) >= 48)))) && jt(jb((jx(jm_charAt_1(l_value, l_index)) or_break jbody) <= 57)))), jfm) {
                l_index = ji(l_index + 1);
            }
            if jr_tv(jt(jb(l_index == l_after)), jfm) {
                l_index = l_exp;
                jr_tpop(jfm);
            }
        }
        { return jr_tv(Double__s_parseDouble_1((jx(jm_substring_2(l_value, 0, l_index)) or_break jbody)), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_digits_2 :: proc(this: i64, p_value: i64, p_size: i64) -> i64 {
    l_value: i64 = p_value;
    l_size: i64 = p_size;
    jfm := jr_enter();
    jbody: {
        l_text: i64 = jr_own(jr_strOfLong(l_value)); defer jr_ldrop(&l_text);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret((jr_concat(jm_substring_2(jr_str("000"), 0, ji(l_size - (jx(jm_length_0(l_text)) or_break jbody))), l_text) if jt(jb((jx(jm_length_0(l_text)) or_break jbody) < l_size)) else l_text), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_text_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_expression: i64 = jr_own(GDInstructionOperands__s_term_1(l_value)); defer jr_ldrop(&l_expression);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_expression)) or_break jbody)) || jt((jx(jm_equals_1(l_expression, jr_str("EMPTY_STRING"))) or_break jbody)))), jfm) {
            { return jr_ret(jr_str(""), jfm); }
        }
        l_plus: i64 = GDInstructionOperands__s_operator_2(l_expression, jr_str("+"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_plus > 0)), jfm) {
            { return jr_ret(jr_concat((jx(jm_text_1(this, (jx(jm_substring_2(l_expression, 0, l_plus)) or_break jbody))) or_break jbody), jm_text_1(this, (jx(jm_substring_1(l_expression, ji(l_plus + 1))) or_break jbody))), jfm); }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_expression, jr_str("\""))) or_break jbody)), jfm) {
            { return jr_ret(GDInstructionOperands__s_unquote_1(l_expression), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_expression, jr_str(".ClickedButtonId()"))) or_break jbody)), jfm) {
            l_objectName: i64 = jr_own(GDInstructionOperands__s_path_1((jx(jm_substring_2(l_expression, 0, (jx(jm_indexOf_1(l_expression, jr_str(".ClickedButtonId()"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_objectName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_ret(jm_getOrDefault_2((jx(jgetf_titleClicks(GDInstructionOperands__uget_state(this))) or_break jbody), l_objectName, jr_str("")), jfm); }
        }
        l_open: i64 = String__m_indexOfChar_1(l_expression, 40);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_open >= 0)) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
            l_function: i64 = jr_own(jm_substring_2(l_expression, 0, l_open)); defer jr_ldrop(&l_function);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_arg: i64 = jr_own(jm_trim_0((jx(jm_substring_2(l_expression, ji(l_open + 1), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody))); defer jr_ldrop(&l_arg);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_startsWith_1(l_function, jr_str("DialogueTree::"))) or_break jbody)), jfm) {
                l_operation: i64 = jr_own(GDInstructionOperands__s_term_1((jx(jm_substring_1(l_function, (jx(jm_length_0(jr_str("DialogueTree::"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_operation);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_equals_1(jr_str("Option"), l_operation)) or_break jbody)), jfm) {
                    { return jr_ret(jm_option_1((jx(jgetf_dialogue(GDInstructionOperands__uget_state(this))) or_break jbody), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody))), jfm); }
                }
                if jr_tv(jt((jx(jm_equals_1(jr_str("OptionsCount"), l_operation)) or_break jbody)), jfm) {
                    { return jr_ret(jr_strOfLong((jx(jm_optionCount_0((jx(jgetf_dialogue(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody)), jfm); }
                }
                { return jr_ret(jm_expression_2((jx(jgetf_dialogue(GDInstructionOperands__uget_state(this))) or_break jbody), l_operation, (jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody)), jfm); }
            }
            if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_endsWith_1(l_function, jr_str(".PickedChoice"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_function, jr_str(".FocusedChoice"))) or_break jbody)))) || jt((jx(jm_endsWith_1(l_function, jr_str(".Speaker"))) or_break jbody)))) || jt((jx(jm_endsWith_1(l_function, jr_str(".Portrait"))) or_break jbody)))), jfm) {
                jm_collect_2(this, (jx(jm_substring_2(l_function, 0, (jx(String__m_indexOfChar_1(l_function, 46)) or_break jbody))) or_break jbody), GDInstructionOperands__uget_other(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody))), jfm) {
                    l_box: i64 = jr_own(jgetf_dialogueBox(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_box);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_box != (jx(GDDialogueBox__sget_EMPTY()) or_break jbody))), jfm) {
                        if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".PickedChoice"))) or_break jbody)), jfm) {
                            { return jr_ret(jm_picked_1(l_box, (jx(jm_frameIndex_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".FocusedChoice"))) or_break jbody)), jfm) {
                            { return jr_ret(jm_focusedChoice_0(l_box), jfm); }
                        }
                        if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".Speaker"))) or_break jbody)), jfm) {
                            { return jr_ret(jm_speaker_0(l_box), jfm); }
                        }
                        { return jr_ret(jm_portrait_0(l_box), jfm); }
                    }
                }
            }
            if jr_tv(jt(jb(jt(jb(jt((jx(jm_endsWith_1(l_function, jr_str(".SelectedItem"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_function, jr_str(".LockedItemChoice"))) or_break jbody)))) || jt((jx(jm_endsWith_1(l_function, jr_str(".FocusedItem"))) or_break jbody)))), jfm) {
                jm_collect_2(this, (jx(jm_substring_2(l_function, 0, (jx(String__m_indexOfChar_1(l_function, 46)) or_break jbody))) or_break jbody), GDInstructionOperands__uget_other(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                    { return jr_ret(jr_str(""), jfm); }
                }
                l_owner: i64 = jr_own(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this))); defer jr_ldrop(&l_owner);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jgetf_characterSelector(l_owner)) or_break jbody) != (jx(GDCharacterSelector__sget_EMPTY()) or_break jbody))), jfm) {
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".LockedItemChoice"))) or_break jbody)), jfm) {
                        { return jr_ret(jm_lockedChoice_0((jx(jgetf_characterSelector(l_owner)) or_break jbody)), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".FocusedItem"))) or_break jbody)), jfm) {
                        { return jr_ret(jm_focused_0((jx(jgetf_characterSelector(l_owner)) or_break jbody)), jfm); }
                    }
                    { return jr_ret(jm_selected_0((jx(jgetf_characterSelector(l_owner)) or_break jbody)), jfm); }
                }
                { return jr_ret(jm_variableText_2(this, (jx(jgetf_gdObject(l_owner)) or_break jbody), jr_str("SelectedItemId")), jfm); }
            }
            if jr_tv(jt(jb(jt(jb(jt((jx(jm_endsWith_1(l_function, jr_str(".ItemIcon"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_function, jr_str(".EquippedItem"))) or_break jbody)))) || jt((jx(jm_endsWith_1(l_function, jr_str(".FailureReason"))) or_break jbody)))), jfm) {
                jm_collect_2(this, (jx(jm_substring_2(l_function, 0, (jx(String__m_indexOfChar_1(l_function, 46)) or_break jbody))) or_break jbody), GDInstructionOperands__uget_other(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                    { return jr_ret(jr_str(""), jfm); }
                }
                l_shop: i64 = jr_own(jgetf_shop(jm_get_1(GDInstructionOperands__uget_other(this), 0))); defer jr_ldrop(&l_shop);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".FailureReason"))) or_break jbody)), jfm) {
                    { return jr_ret(jm_failure_0(l_shop), jfm); }
                }
                { return jr_ret((jm_image_1(l_shop, (jx(jm_text_1(this, l_arg)) or_break jbody)) if jt((jx(jm_endsWith_1(l_function, jr_str(".ItemIcon"))) or_break jbody)) else jm_equipped_1(l_shop, (jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_function, jr_str("SettingsDialog::ChoiceValue"))) or_break jbody)) || jt((jx(jm_equals_1(l_function, jr_str("SettingsDialog::this.gdUtil.ChoiceValue"))) or_break jbody)))), jfm) {
                { return jr_ret(jm_label_1((jx(jgetf_dialogs(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_contains_1(l_function, jr_str(".Swipe::"))) or_break jbody)) && jt((jx(jm_endsWith_1(l_function, jr_str("Average4Direction"))) or_break jbody)))), jfm) {
                { return jr_ret(jm_average_1((jx(jgetf_objectSwipe(GDInstructionOperands__uget_state(this))) or_break jbody), 0), jfm); }
            }
            if jr_tv(jt(jb(jt((jx(jm_contains_1(l_function, jr_str(".Swipe::"))) or_break jbody)) && jt((jx(jm_endsWith_1(l_function, jr_str("Average8Direction"))) or_break jbody)))), jfm) {
                { return jr_ret(jm_average_1((jx(jgetf_objectSwipe(GDInstructionOperands__uget_state(this))) or_break jbody), 1), jfm); }
            }
            jsw_18: {
                jswitch_18 := jr_own(l_function); defer jr_ldrop(&jswitch_18); jr_tpop(jfm);
                l_globalTextPath: i64 = 0; defer jr_ldrop(&l_globalTextPath);
                        l_comma: i64 = 0;
                        l_source: i64 = 0; defer jr_ldrop(&l_source);
                        l_values: i64 = 0; defer jr_ldrop(&l_values);
                        l_last: i64 = 0;
                        l_first: i64 = 0;
                        l_whole: i64 = 0; defer jr_ldrop(&l_whole);
                        l_find: i64 = 0; defer jr_ldrop(&l_find);
                        l_replacement: i64 = 0; defer jr_ldrop(&l_replacement);
                        l_found: i64 = 0;
                        l_end: i64 = 0;
                        l_split: i64 = 0;
                        l_original: i64 = 0; defer jr_ldrop(&l_original);
                        l_begin: i64 = 0;
                        l_length: i64 = 0;
                        l_layoutComma: i64 = 0;
                        l_millis: i64 = 0;
                        l_clock: i64 = 0; defer jr_ldrop(&l_clock);
                        if jr_seq(jswitch_18, jr_str("")) {
                    { return jr_ret(jm_text_1(this, l_arg), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.DesktopPath")) || jr_seq(jswitch_18, jr_str("FileSystem::DesktopPath")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.DesktopPath")) {
                    { return jr_ret(jm_desktopPath_0((jx(GDDirectories__s_getInstance_0()) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.DocumentsPath")) || jr_seq(jswitch_18, jr_str("FileSystem::DocumentsPath")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.DocumentsPath")) {
                    { return jr_ret(jm_documentsPath_0((jx(GDDirectories__s_getInstance_0()) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.PathDelimiter")) || jr_seq(jswitch_18, jr_str("FileSystem::PathDelimiter")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.PathDelimiter")) {
                    { return jr_ret(jr_strOfChar((jx(FileSystem__s_PathDelimiter_0()) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.UserHomePath")) || jr_seq(jswitch_18, jr_str("FileSystem::UserHomePath")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.UserHomePath")) {
                    { return jr_ret(FileSystem__s_UserHomePath_0(), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.DirectoryName")) || jr_seq(jswitch_18, jr_str("FileSystem::DirectoryName")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.DirectoryName")) {
                    { return jr_ret(FileSystem__s_DirectoryName_1((jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("FileSystem.ExtensionName")) || jr_seq(jswitch_18, jr_str("FileSystem::ExtensionName")) || jr_seq(jswitch_18, jr_str("FileSystem::this.gdUtil.ExtensionName")) {
                    { return jr_ret(FileSystem__s_ExtensionName_1((jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("LastPressedKey")) {
                    { return jr_ret(jm_lastPressedKey_0(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("Toolbar::SelectedTool")) || jr_seq(jswitch_18, jr_str("Toolbar::this.gdUtil.SelectedTool")) {
                    { return jr_ret(jgetf_selectedTool(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("NewLine")) {
                    { return jr_ret(jr_str("\n"), jfm); }
                } else if jr_seq(jswitch_18, jr_str("GetArgumentAsString")) {
                    { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(jm_getOrDefault_2(GDInstructionOperands__uget_arguments(this), (jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody), jr_str(""))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("VariableString")) {
                    { return jr_ret(jm_variableText_2(this, (jx(jm_scope_1(this, l_arg)) or_break jbody), ((jx(jm_structurePath_1(this, l_arg)) or_break jbody) if jt((jx(jm_contains_1(l_arg, jr_str("["))) or_break jbody)) else (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_18, jr_str("GlobalVariableString")) {
                    jr_lset(&l_globalTextPath, (jm_structurePath_1(this, l_arg) if jt(jb(jt((jx(jm_contains_1(l_arg, jr_str("]["))) or_break jbody)) || jt((jx(jm_contains_1(l_arg, jr_str("."))) or_break jbody)))) else GDInstructionOperands__s_path_1(l_arg)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_implicitStructureStrings(GDInstructionOperands__uget_game(this))) or_break jbody), l_globalTextPath)) or_break jbody)), jfm) {
                        { return jr_ret(jm_get_1((jx(jgetf_implicitStructureStrings(GDInstructionOperands__uget_game(this))) or_break jbody), l_globalTextPath), jfm); }
                    }
                    { return jr_ret(jm_variableText_2(this, GDInstructionOperands__uget_game(this), l_globalTextPath), jfm); }
                } else if jr_seq(jswitch_18, jr_str("Choose::RandomString")) || jr_seq(jswitch_18, jr_str("Choose::this.gdUtil.RandomString")) {
                    { return jr_ret(jm_choose_1(this, l_arg), jfm); }
                } else if jr_seq(jswitch_18, jr_str("ArrayTools::Join")) || jr_seq(jswitch_18, jr_str("ArrayTools::this.gdUtil.Join")) {
                    l_comma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_source, jm_trim_0((jx(jm_substring_2(l_arg, 0, l_comma)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_values, jm_get_2(GDInstructionOperands__uget_variables(this), (jx(jm_scope_1(this, l_source)) or_break jbody), (jx(GDInstructionOperands__s_path_1(l_source)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jb(jisa(jclass(l_values), jcid_JArray))))), jfm) {
                        { return jr_ret(jr_str(""), jfm); }
                    }
                    { return jr_ret(String__s_join_2((jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_comma + 1))) or_break jbody))) or_break jbody), l_values), jfm); }
                } else if jr_seq(jswitch_18, jr_str("StrReplaceAll")) || jr_seq(jswitch_18, jr_str("StrReplaceOne")) {
                    l_last = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_first = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_last)) or_break jbody), jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_whole, jm_text_1(this, (jx(jm_substring_2(l_arg, 0, l_first)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_find, jm_text_1(this, (jx(jm_substring_2(l_arg, ji(l_first + 1), l_last)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_replacement, jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_last + 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_equals_1(l_function, jr_str("StrReplaceAll"))) or_break jbody)), jfm) {
                        { return jr_ret(jm_replace_2(l_whole, l_find, l_replacement), jfm); }
                    }
                    l_found = jm_indexOf_1(l_whole, l_find);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_ret((l_whole if jt(jb(l_found < 0)) else jr_concat(jr_concat((jx(jm_substring_2(l_whole, 0, l_found)) or_break jbody), l_replacement), jm_substring_1(l_whole, ji(l_found + (jx(jm_length_0(l_find)) or_break jbody))))), jfm); }
                } else if jr_seq(jswitch_18, jr_str("SubStr")) {
                    l_end = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_split = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_end)) or_break jbody), jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_original, jm_text_1(this, (jx(jm_substring_2(l_arg, 0, l_split)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_begin = jr_lmin((jx(jm_length_0(l_original)) or_break jbody), jr_lmax(0, jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_split + 1), l_end)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_length = jr_lmax(0, jr_d2i(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_end + 1))) or_break jbody))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_ret(jm_substring_2(l_original, l_begin, ji(l_begin + jr_lmin(l_length, ji((jx(jm_length_0(l_original)) or_break jbody) - l_begin)))), jfm); }
                } else if jr_seq(jswitch_18, jr_str("VoiceRecognition::RetrieveStatus")) || jr_seq(jswitch_18, jr_str("VoiceRecognition::this.gdUtil.RetrieveStatus")) {
                    { return jr_ret(jm_status_0((jx(jgetf_voiceRecognition(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("VoiceRecognition::RetrieveError")) || jr_seq(jswitch_18, jr_str("VoiceRecognition::this.gdUtil.RetrieveError")) {
                    { return jr_ret(jm_error_0((jx(jgetf_voiceRecognition(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("VoiceRecognition::RetrievetResultText")) || jr_seq(jswitch_18, jr_str("VoiceRecognition::this.gdUtil.RetrievetResultText")) {
                    { return jr_ret(jm_result_0((jx(jgetf_voiceRecognition(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("Gamepads::this.gdUtil.GamepadType")) {
                    { return jr_ret(jm_gamepadType_1(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_18, jr_str("Gamepads::this.gdUtil.LastButtonString")) {
                    l_layoutComma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_ret(jm_lastGamepadButton_2(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_layoutComma)) or_break jbody))) or_break jbody)), (jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_layoutComma + 1))) or_break jbody))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("CommonUtils::this.gdUtil.ToLocaleString")) {
                    { return jr_ret(jm_format_1((jx(NumberFormat__s_getNumberInstance_0()) or_break jbody), (jx(jm_number_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("TimeFormatter::ClipTime")) || jr_seq(jswitch_18, jr_str("TimeFormatter::this.gdUtil.ClipTime")) {
                    if true {
                        l_seconds: i64 = jr_lmax(0, Math__s_round_1(jm_number_1(this, l_arg)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_partial: i64 = jr_own(jr_concat(jr_concat((jx(jm_digits_2(this, jlrem(jldiv(l_seconds, 60), 60), 2)) or_break jbody), jr_str(":")), jm_digits_2(this, jlrem(l_seconds, 60), 2))); defer jr_ldrop(&l_partial);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((l_partial if jt(jb(l_seconds < 3600)) else jr_concat(jr_concat(jm_digits_2(this, jldiv(l_seconds, 3600), 2), jr_str(":")), l_partial)), jfm); }
                    }
                } else if jr_seq(jswitch_18, jr_str("TimeFormatter::this.gdUtil.SecondsToHHMMSS000")) {
                    l_millis = Math__s_floorMod_2(jr_d2l((jd(jf(jm_number_1(this, l_arg)) * jf(jd(1000.0))))), 86400000);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_clock, jr_concat(jr_concat(jr_concat(jr_concat(jr_concat(jr_concat((jx(jm_digits_2(this, jldiv(l_millis, 3600000), 2)) or_break jbody), jr_str(":")), (jx(jm_digits_2(this, jlrem(jldiv(l_millis, 60000), 60), 2)) or_break jbody)), jr_str(":")), (jx(jm_digits_2(this, jlrem(jldiv(l_millis, 1000), 60), 2)) or_break jbody)), jr_str(".")), jm_digits_2(this, jlrem(l_millis, 1000), 3)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_ret((jm_substring_1(l_clock, 3) if jt(jb(l_millis < 3600000)) else l_clock), jfm); }
                } else if jr_seq(jswitch_18, jr_str("PlayerAuthentication::this.gdUtil.Username")) {
                    { return jr_ret(jr_str(""), jfm); }
                } else if jr_seq(jswitch_18, jr_str("SwipeGesture::Layer")) || jr_seq(jswitch_18, jr_str("SwipeGesture::this.gdUtil.Layer")) {
                    { return jr_ret(jgetf_layer(jgetf_swipe(GDInstructionOperands__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_18, jr_str("LargeNumberToString")) || jr_seq(jswitch_18, jr_str("ToString")) {
                    { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(Double__s_valueOf_1(jm_number_1(this, l_arg))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("PlayingCard::Color")) || jr_seq(jswitch_18, jr_str("PlayingCard::this.gdUtil.Color")) {
                    { return jr_ret(GDInstructionOperands__s_cardColor_1((jx(jm_number_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_18, jr_str("ColorConversion::HslToRgb")) || jr_seq(jswitch_18, jr_str("ColorConversion::this.gdUtil.HslToRgb")) {
                    { return jr_ret(jm_hslToRgb_1(this, l_arg), jfm); }
                } else if jr_seq(jswitch_18, jr_str("ColorConversion::RgbMean")) || jr_seq(jswitch_18, jr_str("ColorConversion::this.gdUtil.RgbMean")) {
                    { return jr_ret(jm_rgbMean_1(this, l_arg), jfm); }
                } else {
                    if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_function, jr_str(".VariableString"))) or_break jbody)) && jt(jb(GDInstructionOperands__uget_selected(this) < (jx(jm_size_0(GDInstructionOperands__uget_selection(this))) or_break jbody))))), jfm) {
                        l_anyType: i64 = jr_own(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this)))); defer jr_ldrop(&l_anyType);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_equals_1(l_function, jr_concat((jx(jgetf_name(l_anyType)) or_break jbody), jr_str(".VariableString")))) or_break jbody)), jfm) {
                            { return jr_ret(jm_variableText_2(this, l_anyType, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody)), jfm); }
                        }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".AnimationName"))) or_break jbody)), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - (jx(jm_length_0(jr_str(".AnimationName"))) or_break jbody)))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                            { return jr_ret(jr_str(""), jfm); }
                        }
                        l_anyType: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_anyType);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret(jm_getAnimationFromIndex_1(l_anyType, (jx(jgetf_animation(l_anyType)) or_break jbody)), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".ObjectName"))) or_break jbody)), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - (jx(jm_length_0(jr_str(".ObjectName"))) or_break jbody)))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jgetf_name(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_other(this), 0)))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".String"))) or_break jbody)), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - (jx(jm_length_0(jr_str(".String"))) or_break jbody)))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jm_Text_0((jx(jm_get_1(GDInstructionOperands__uget_other(this), 0)) or_break jbody))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str("GDGameLayer.Text"))) or_break jbody)), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - (jx(jm_length_0(jr_str("GDGameLayer.Text"))) or_break jbody)))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jm_Text_0((jx(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this))) or_break jbody))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".VariableString"))) or_break jbody)), jfm) {
                        { return jr_ret(jm_objectText_2(this, (jx(jm_substring_2(l_function, 0, (jx(String__m_indexOfChar_1(l_function, 46)) or_break jbody))) or_break jbody), l_arg), jfm); }
                    }
                    if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_function, jr_str(".Animation::Name"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_function, jr_str(".Animation::this.gdUtil.Name"))) or_break jbody)))), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, (jx(String__m_indexOfChar_1(l_function, 46)) or_break jbody))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                            { return jr_ret(jr_str(""), jfm); }
                        }
                        l_animated: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_animated);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret(jm_getAnimationFromIndex_1(l_animated, (jx(jgetf_animation(l_animated)) or_break jbody)), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".AnimationName"))) or_break jbody)), jfm) {
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - (jx(jm_length_0(jr_str(".AnimationName"))) or_break jbody)))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                            { return jr_ret(jr_str(""), jfm); }
                        }
                        l_anyType: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_anyType);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret(jm_getAnimationFromIndex_1(l_anyType, (jx(jgetf_animation(l_anyType)) or_break jbody)), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".ObjectName"))) or_break jbody)), jfm) {
                        if jr_tv(jt(jnot((jx(jm_isEmpty_0((jx(jgetf_clickedObject(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody))), jfm) {
                            { return jr_ret(jgetf_clickedObject(GDInstructionOperands__uget_state(this)), jfm); }
                        }
                        jm_collect_2(this, (jx(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - 11))) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jgetf_name(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_other(this), 0)))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_endsWith_1(l_function, jr_str(".Layer"))) or_break jbody)), jfm) {
                        l_name: i64 = jr_own(jm_substring_2(l_function, 0, ji((jx(jm_length_0(l_function)) or_break jbody) - 6))); defer jr_ldrop(&l_name);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jisa(jclass((jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_name)) or_break jbody)), jcid_GDGameLayer))), jfm) {
                            { return jr_ret(jgetf_gdLayerName(jgetf_gdObject((jm_get_1(GDInstructionOperands__uget_arguments(this), l_name)))), jfm); }
                        }
                        if jr_tv(jt(jb(jt(jb(GDInstructionOperands__uget_selected(this) < (jx(jm_size_0(GDInstructionOperands__uget_selection(this))) or_break jbody))) && jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this))))) or_break jbody))) or_break jbody)))), jfm) {
                            { return jr_ret(jgetf_gdLayerName(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this)))), jfm); }
                        }
                        jm_collect_2(this, l_name, GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_ret((jr_str("") if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jgetf_gdLayerName(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_other(this), 0)))), jfm); }
                    }
                    { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(Double__s_valueOf_1(jm_number_1(this, l_expression))) or_break jbody)), jfm); }
                }
            }
        }
        if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_eventNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_expression)) or_break jbody)), jfm) {
            { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(jm_get_1((jx(jgetf_eventNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_expression)) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionOperands__uget_arguments(this), l_expression)) or_break jbody)), jfm) {
            { return jr_ret(GDInstructionOperands__s_stringValue_1((jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_expression)) or_break jbody)), jfm); }
        }
        l_name: i64 = jr_own(GDInstructionOperands__s_path_1(l_expression)); defer jr_ldrop(&l_name);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_separator: i64 = String__m_indexOfChar_1(l_expression, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_separator > 0)) && jt(jnot((jx(jm_startsWith_1(l_expression, jr_str("this."))) or_break jbody))))) && jt(jnot((jx(jm_startsWith_1(l_expression, jr_str("globals."))) or_break jbody))))) && jt(jnot((jx(jm_startsWith_1(l_expression, jr_str("gameGlobals."))) or_break jbody))))), jfm) {
            jm_collect_2(this, (jx(jm_substring_2(l_expression, 0, l_separator)) or_break jbody), GDInstructionOperands__uget_other(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody))), jfm) {
                l_data: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_data);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_property: i64 = jr_own(jm_substring_1(l_expression, ji(l_separator + 1))); defer jr_ldrop(&l_property);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_arrayStart: i64 = String__m_indexOfChar_1(l_property, 91);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(l_arrayStart > 0)) && jt((jx(jm_endsWith_1(l_property, jr_str("]"))) or_break jbody)))) && jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_data, (jx(jm_substring_2(l_property, 0, l_arrayStart)) or_break jbody))) or_break jbody)))), jfm) {
                    { return jr_ret(jm_variableText_2(this, l_data, l_property), jfm); }
                }
                if jr_tv(jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_data, l_property)) or_break jbody)), jfm) {
                    { return jr_ret(jm_variableText_2(this, l_data, l_property), jfm); }
                }
            }
        }
        l_bracket: i64 = String__m_indexOfChar_1(l_name, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_bracket > 0)) && jt((jx(jm_endsWith_1(l_name, jr_str("]"))) or_break jbody)))) && jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), (jx(jm_owner_1(this, l_name)) or_break jbody), (jx(jm_substring_2(l_name, 0, l_bracket)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_ret(jm_variableText_2(this, (jx(jm_owner_1(this, l_name)) or_break jbody), l_name), jfm); }
        }
        l_close: i64 = jm_indexOf_2(l_name, jr_str("]."), ji(l_bracket + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_bracket > 0)) && jt(jb(l_close > l_bracket)))), jfm) {
            l_index: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_name, ji(l_bracket + 1), l_close)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_field: i64 = jr_own(jr_concat(jr_concat((jx(jm_substring_2(l_name, 0, ji(l_bracket + 1))) or_break jbody), jr_strOfLong(l_index)), jm_substring_1(l_name, l_close))); defer jr_ldrop(&l_field);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_structureStrings(GDInstructionOperands__uget_state(this))) or_break jbody), l_field)) or_break jbody)), jfm) {
                { return jr_ret(jm_get_1((jx(jgetf_structureStrings(GDInstructionOperands__uget_state(this))) or_break jbody), l_field), jfm); }
            }
            l_childPath: i64 = jr_own(jm_structurePath_1(this, l_field)); defer jr_ldrop(&l_childPath);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_childOwner: i64 = jr_own(jm_scope_1(this, l_expression)); defer jr_ldrop(&l_childOwner);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_childOwner, l_childPath)) or_break jbody)), jfm) {
                { return jr_ret(jm_variableText_2(this, l_childOwner, l_childPath), jfm); }
            }
        }
        l_scope: i64 = jr_own(jm_scope_1(this, l_expression)); defer jr_ldrop(&l_scope);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_scope, l_name)) or_break jbody)), jfm) {
            { return jr_ret(jm_variableText_2(this, l_scope, l_name), jfm); }
        }
        l_field: i64 = String__m_indexOfChar_1(l_expression, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_field > 0)) && jt((jx(Character__s_isJavaIdentifierStart_1((jx(jm_charAt_1(l_expression, 0)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_ret(jm_objectText_2(this, (jx(jm_substring_2(l_expression, 0, l_field)) or_break jbody), (jx(jm_substring_1(l_expression, ji(l_field + 1))) or_break jbody)), jfm); }
        }
        { return jr_ret(l_expression, jfm); }
    }
    return 0;
}
GDInstructionOperands__m_numericVariable_2 :: proc(this: i64, p_scope: i64, p_path: i64) -> i64 {
    l_scope: i64 = p_scope;
    l_path: i64 = p_path;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_scope == GDInstructionOperands__uget_scene(this))) && jt((jx(jm_containsKey_1((jx(jgetf_sliderNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_path)) or_break jbody)))), jfm) {
            { return jr_tv(jm_doubleValue_0(jm_get_1((jx(jgetf_sliderNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_path)), jfm); }
        }
        if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_scope, l_path)) or_break jbody))), jfm) {
            { return jd(0.0); }
        }
        l_value: i64 = jr_own(jm_get_2(GDInstructionOperands__uget_variables(this), l_scope, l_path)); defer jr_ldrop(&l_value);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Number))), jfm) {
            { return jr_tv(jm_doubleValue_0((l_value)), jfm); }
        }
        if jr_tv(jt(jb(jisa(jclass(l_value), jcid_Boolean))), jfm) {
            { return jr_tv(jl2d((1 if jt(jm_equals_1(Boolean__sget_TRUE(), l_value)) else 0)), jfm); }
        }
        l_literal: i64 = jr_own(jm_trim_0((jx(jm_toString_0(l_value)) or_break jbody))); defer jr_ldrop(&l_literal);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_literal)) or_break jbody)), jfm) {
            { return jd(0.0); }
        }
        { return jr_tv(Double__s_parseDouble_1(l_literal), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_behaviorValue_3 :: proc(this: i64, p_layer: i64, p_function: i64, p_argument: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_function: i64 = p_function;
    l_argument: i64 = p_argument;
    jfm := jr_enter();
    jbody: {
        l_method: i64 = jr_own(jm_replace_2(l_function, jr_str("::this.gdUtil."), jr_str("::"))); defer jr_ldrop(&l_method);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_contains_1(l_method, jr_str(".PlayingCard::"))) or_break jbody)), jfm) {
            { return jr_tv(GDInstructionOperands__s_cardNumber_2((jx(jm_cardId_2(this, l_layer, jr_str("PlayingCard"))) or_break jbody), (jx(jm_substring_1(l_method, ji((jx(jm_lastIndexOf_1(l_method, jr_str("::"))) or_break jbody) + 2))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_endsWith_1(l_method, jr_str("::AimingAngle"))) or_break jbody)), jfm) {
            { return jr_tv(jm_angle_0((jx(jm_turret_1((jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(jm_substring_2(l_method, ji((jx(String__m_indexOfChar_1(l_method, 46)) or_break jbody) + 1), (jx(jm_indexOf_1(l_method, jr_str("::"))) or_break jbody))) or_break jbody))) or_break jbody)), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_method, jr_str(".PathPainter::IntersectionX"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_method, jr_str(".PathPainter::IntersectionY"))) or_break jbody)))), jfm) {
            if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_fieldPaths(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer)) or_break jbody)), jfm) {
                l_path: i64 = jr_own(jm_get_1((jx(jgetf_fieldPaths(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer)); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv((jgetf_hitX(l_path) if jt(jm_endsWith_1(l_method, jr_str("IntersectionX"))) else jgetf_hitY(l_path)), jfm); }
            }
            l_field: i64 = jr_own(jr_concat(jr_str("__behavior.PathPainter.MarchingSquare"), jm_substring_1(l_method, ji((jx(jm_indexOf_1(l_method, jr_str("::"))) or_break jbody) + 2)))); defer jr_ldrop(&l_field);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_has_2(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_field)) or_break jbody)), jfm) {
                { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_field), jfm); }
            }
        }
        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unknown behavior expression "), l_function)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDInstructionOperands__m_groupCenter_2 :: proc(this: i64, p_group: i64, p_horizontal: i64) -> i64 {
    l_group: i64 = p_group;
    l_horizontal: i64 = p_horizontal;
    jfm := jr_enter();
    jbody: {
        l_layers: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(this, (jx(jm_trim_0(l_group)) or_break jbody), l_layers);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_min: i64 = Double__sget_POSITIVE_INFINITY();
        jr_tpop(jfm);
        l_max: i64 = Double__sget_NEGATIVE_INFINITY();
        jr_tpop(jfm);
        if true {
            jiterable_19 := jr_own(l_layers); defer jr_ldrop(&jiterable_19); jr_tpop(jfm);
            jiterator_19 := jr_own(jm_iterator_0(jiterable_19)); defer jr_ldrop(&jiterator_19); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_19), jfm) != 0 {
                l_layer: i64 = jr_own(jm_next_0(jiterator_19)); defer jr_ldrop(&l_layer); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)), jfm) {
                { continue; }
            }
            l_min = jr_dmin(l_min, GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_layer)) or_break jbody), (jr_str("BoundingBoxLeft") if jt(l_horizontal) else jr_str("BoundingBoxTop"))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_max = jr_dmax(l_max, GDInstructionOperands__s_property_2((jx(jgetf_gdObject(l_layer)) or_break jbody), (jr_str("BoundingBoxRight") if jt(l_horizontal) else jr_str("BoundingBoxBottom"))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv((jd(jf((jd(jf(l_min) + jf(l_max)))) * jf(jd(0.5))) if jt(jb(jf(l_min) <= jf(l_max))) else jd(0.0)), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_betweenPositions_2 :: proc(this: i64, p_coordinates: i64, p_distance: i64) -> i64 {
    l_coordinates: i64 = p_coordinates;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
    jbody: {
        l_third: i64 = GDInstructionOperands__s_operator_2(l_coordinates, jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_second: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_coordinates, 0, l_third)) or_break jbody), jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_first: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_coordinates, 0, l_second)) or_break jbody), jr_str(","));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x1: i64 = jm_number_1(this, (jx(jm_substring_2(l_coordinates, 0, l_first)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y1: i64 = jm_number_1(this, (jx(jm_substring_2(l_coordinates, ji(l_first + 1), l_second)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x2: i64 = jm_number_1(this, (jx(jm_substring_2(l_coordinates, ji(l_second + 1), l_third)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y2: i64 = jm_number_1(this, (jx(jm_substring_1(l_coordinates, ji(l_third + 1))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_distance), jfm) {
            { return jr_tv(Math__s_hypot_2(jd(jf(l_x2) - jf(l_x1)), jd(jf(l_y2) - jf(l_y1))), jfm); }
        }
        { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jd(jf(l_y2) - jf(l_y1)), jd(jf(l_x2) - jf(l_x1)))), jfm); }
    }
    return 0;
}
GDInstructionOperands__m_number_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        l_expression: i64 = jr_own(GDInstructionOperands__s_term_1(l_value)); defer jr_ldrop(&l_expression);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isEmpty_0(l_expression)) or_break jbody)), jfm) {
            { return jd(0.0); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_expression, jr_str("gameTickTimeDelayHelper.startTime"))) or_break jbody)) || jt((jx(jm_equals_1(l_expression, jr_str("this.gameTickTimeDelayHelper.startTime"))) or_break jbody)))), jfm) {
            { return jr_tv(jl2d(jgetf_startTime(jgetf_globalsGameTickTimeDelayHelper(GDInstructionOperands__uget_util(this)))), jfm); }
        }
        jtry_20: {
            { return jr_tv((jx(Double__s_parseDouble_1(l_expression)) or_break jtry_20), jfm); }
        }
        if jexc != 0 && (jr_catch(jcid_NumberFormatException)) {
            l_notLiteral: i64 = jr_excTake(); defer jr_ldrop(&l_notLiteral); jr_tpop(jfm);
        }
        if jexc != 0 { return 0; }
        l_split: i64 = GDInstructionOperands__s_operator_2(l_expression, jr_str("+-"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_split < 0)), jfm) {
            l_split = GDInstructionOperands__s_operator_2(l_expression, jr_str("*/"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(l_split > 0)), jfm) {
            l_left: i64 = jm_number_1(this, (jx(jm_substring_2(l_expression, 0, l_split)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_right: i64 = jm_number_1(this, (jx(jm_substring_1(l_expression, ji(l_split + 1))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsw_22: {
                jswitch_22 := jr_tv((jx(jm_charAt_1(l_expression, l_split)) or_break jbody), jfm);
                if jswitch_22 == 43 {
                    { return jr_tv(jd(jf(l_left) + jf(l_right)), jfm); }
                } else if jswitch_22 == 45 {
                    { return jr_tv(jd(jf(l_left) - jf(l_right)), jfm); }
                } else if jswitch_22 == 42 {
                    { return jr_tv(jd(jf(l_left) * jf(l_right)), jfm); }
                } else {
                    { return jr_tv(jd(jf(l_left) / jf(l_right)), jfm); }
                }
            }
        }
        if jr_tv(jt((jx(jm_startsWith_1(l_expression, jr_str("-"))) or_break jbody)), jfm) {
            { return jr_tv(jd(-jf(jm_number_1(this, (jx(jm_substring_1(l_expression, 1)) or_break jbody)))), jfm); }
        }
        l_open: i64 = String__m_indexOfChar_1(l_expression, 40);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_open >= 0)) && jt((jx(jm_endsWith_1(l_expression, jr_str(")"))) or_break jbody)))), jfm) {
            l_function: i64 = jr_own(jm_substring_2(l_expression, 0, l_open)); defer jr_ldrop(&l_function);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_arg: i64 = jr_own(jm_substring_2(l_expression, ji(l_open + 1), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))); defer jr_ldrop(&l_arg);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_contains_1(l_function, jr_str(".Swipe::"))) or_break jbody)), jfm) {
                { return jr_tv(jm_measure_1((jx(jgetf_objectSwipe(GDInstructionOperands__uget_state(this))) or_break jbody), l_function), jfm); }
            }
            if jr_tv(jt((jx(jm_startsWith_1(l_function, jr_str("SwipeGesture::"))) or_break jbody)), jfm) {
                { return jr_tv(jm_value_2((jx(jgetf_swipe(GDInstructionOperands__uget_state(this))) or_break jbody), l_function, (jx(jm_sceneTime_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
            }
            jsw_23: {
                jswitch_23 := jr_own(l_function); defer jr_ldrop(&jswitch_23); jr_tpop(jfm);
                l_axes: i64 = 0;
                        l_centerX: i64 = 0;
                        l_mouseLayerX: i64 = 0; defer jr_ldrop(&l_mouseLayerX);
                        l_centerY: i64 = 0;
                        l_mouseLayerY: i64 = 0; defer jr_ldrop(&l_mouseLayerY);
                        l_divider: i64 = 0;
                        l_lhs: i64 = 0;
                        l_rhs: i64 = 0;
                        l_weight: i64 = 0;
                        l_boundary: i64 = 0;
                        l_from: i64 = 0;
                        l_last: i64 = 0;
                        l_first: i64 = 0;
                        l_idExpression: i64 = 0; defer jr_ldrop(&l_idExpression);
                        l_touchSeparator: i64 = 0;
                        l_touchId: i64 = 0;
                        l_moduloComma: i64 = 0;
                        l_divisor: i64 = 0;
                        l_powerComma: i64 = 0;
                        l_pixelComma: i64 = 0;
                        l_px: i64 = 0;
                        l_py: i64 = 0;
                        l_roundSeparator: i64 = 0;
                        l_precision: i64 = 0;
                        l_stepSeparator: i64 = 0;
                        l_limitSeparator: i64 = 0;
                        l_floatComma: i64 = 0;
                        l_comma: i64 = 0;
                        l_angleSeparator: i64 = 0;
                        l_axis: i64 = 0; defer jr_ldrop(&l_axis);
                        l_music: i64 = 0; defer jr_ldrop(&l_music);
                        l_splitAt: i64 = 0;
                        l_sourceName: i64 = 0; defer jr_ldrop(&l_sourceName);
                        l_items: i64 = 0; defer jr_ldrop(&l_items);
                        l_sought: i64 = 0;
                        l_separator: i64 = 0;
                        l_inventoryName: i64 = 0; defer jr_ldrop(&l_inventoryName);
                        l_itemName: i64 = 0; defer jr_ldrop(&l_itemName);
                        l_dot: i64 = 0;
                        if jr_seq(jswitch_23, jr_str("Gamepads::GamepadCount")) || jr_seq(jswitch_23, jr_str("Gamepads::this.gdUtil.GamepadCount")) {
                    { return jr_tv(jl2d(jm_gamepadCount_0(GDInstructionOperands__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("SpriteMultitouchJoystick::StickAngle")) || jr_seq(jswitch_23, jr_str("SpriteMultitouchJoystick::this.gdUtil.StickAngle")) || jr_seq(jswitch_23, jr_str("SpriteMultitouchJoystick::StickForce")) || jr_seq(jswitch_23, jr_str("SpriteMultitouchJoystick::this.gdUtil.StickForce")) {
                    if true {
                        l_separator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(l_separator < 0)), jfm) {
                            { return jd(0.0); }
                        }
                        { return jr_tv(jm_touchStick_3(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_separator)) or_break jbody))) or_break jbody)), (jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_separator + 1))) or_break jbody))) or_break jbody), (jx(jm_endsWith_1(l_function, jr_str("StickAngle"))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("Gamepads::StickAngle")) || jr_seq(jswitch_23, jr_str("Gamepads::this.gdUtil.StickAngle")) || jr_seq(jswitch_23, jr_str("Gamepads::StickForce")) || jr_seq(jswitch_23, jr_str("Gamepads::this.gdUtil.StickForce")) {
                    if true {
                        l_stickComma: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jm_stick_3(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_stickComma)) or_break jbody))) or_break jbody)), (jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_stickComma + 1))) or_break jbody))) or_break jbody), (jx(jm_endsWith_1(l_function, jr_str("StickAngle"))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("Gamepads::LastButtonID")) || jr_seq(jswitch_23, jr_str("Gamepads::this.gdUtil.LastButtonID")) {
                    { return jr_tv(jl2d(jm_lastButtonId_1(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Gamepads::AxisValue")) || jr_seq(jswitch_23, jr_str("Gamepads::this.gdUtil.AxisValue")) {
                    if true {
                        l_lastComma: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_firstComma: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_lastComma)) or_break jbody), jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jm_axisValue_3(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_firstComma)) or_break jbody))) or_break jbody)), (jx(jm_text_1(this, (jx(jm_substring_2(l_arg, ji(l_firstComma + 1), l_lastComma)) or_break jbody))) or_break jbody), (jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_lastComma + 1))) or_break jbody))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("SettingsDialog::NumberValue")) || jr_seq(jswitch_23, jr_str("SettingsDialog::this.gdUtil.NumberValue")) {
                    { return jr_tv(jm_number_1((jx(jgetf_dialogs(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("StrFind")) {
                    if true {
                        l_separator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(l_separator < 0)), jfm) {
                            { return jl2d((-1)); }
                        }
                        l_searched: i64 = jr_own(jm_text_1(this, (jx(jm_substring_2(l_arg, 0, l_separator)) or_break jbody))); defer jr_ldrop(&l_searched);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jl2d(jm_indexOf_1(l_searched, (jx(jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_separator + 1))) or_break jbody))) or_break jbody))), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("StrLength")) {
                    { return jr_tv(jl2d(jm_length_0((jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("DistanceBetweenPositions")) {
                    { return jr_tv(jm_betweenPositions_2(this, l_arg, 1), jfm); }
                } else if jr_seq(jswitch_23, jr_str("DeviceSensors::OrientationAlpha")) || jr_seq(jswitch_23, jr_str("DeviceSensors::this.gdUtil.OrientationAlpha")) {
                    { return jr_tv(jm_orientationAlpha_0(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("DeviceSensors::OrientationBeta")) || jr_seq(jswitch_23, jr_str("DeviceSensors::this.gdUtil.OrientationBeta")) {
                    { return jr_tv(jm_orientationBeta_0(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("DeviceSensors::OrientationGamma")) || jr_seq(jswitch_23, jr_str("DeviceSensors::this.gdUtil.OrientationGamma")) {
                    { return jr_tv(jm_orientationGamma_0(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("SaveState::TimeSinceLastSave")) || jr_seq(jswitch_23, jr_str("SaveState::this.gdUtil.TimeSinceLastSave")) {
                    { return jr_tv(jm_elapsed_2((jx(jgetf_saves(GDInstructionOperands__uget_state(this))) or_break jbody), 1, (jx(jm_sceneTime_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("SaveState::TimeSinceLastLoad")) || jr_seq(jswitch_23, jr_str("SaveState::this.gdUtil.TimeSinceLastLoad")) {
                    { return jr_tv(jm_elapsed_2((jx(jgetf_saves(GDInstructionOperands__uget_state(this))) or_break jbody), 0, (jx(jm_sceneTime_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ToRad")) {
                    { return jr_tv(Math__s_toRadians_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ToDeg")) {
                    { return jr_tv(Math__s_toDegrees_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("cos")) {
                    { return jr_tv(Math__s_cos_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("sign")) {
                    { return jr_tv(Math__s_signum_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("sin")) {
                    { return jr_tv(Math__s_sin_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("atan2")) {
                    l_axes = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(Math__s_atan2_2((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_axes)) or_break jbody))) or_break jbody), jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_axes + 1))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("AngleBetweenPositions")) {
                    { return jr_tv(jm_betweenPositions_2(this, l_arg, 0), jfm); }
                } else if jr_seq(jswitch_23, jr_str("FindCenterOfObjects::CenterOfObjectsX")) || jr_seq(jswitch_23, jr_str("FindCenterOfObjects::this.gdUtil.CenterOfObjectsX")) || jr_seq(jswitch_23, jr_str("FindCenterOfObjects::CenterOfObjectsY")) || jr_seq(jswitch_23, jr_str("FindCenterOfObjects::this.gdUtil.CenterOfObjectsY")) {
                    if true {
                        jm_collect_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), GDInstructionOperands__uget_other(this));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_horizontal: i64 = jm_endsWith_1(l_function, jr_str("X"));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_min: i64 = Integer__sget_MAX_VALUE();
                        jr_tpop(jfm);
                        l_max: i64 = Integer__sget_MIN_VALUE();
                        jr_tpop(jfm);
                        if true {
                            jiterable_24 := jr_own(GDInstructionOperands__uget_other(this)); defer jr_ldrop(&jiterable_24); jr_tpop(jfm);
                            jiterator_24 := jr_own(jm_iterator_0(jiterable_24)); defer jr_ldrop(&jiterator_24); jr_tpop(jfm);
                            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_24), jfm) != 0 {
                                l_item: i64 = jr_own(jm_next_0(jiterator_24)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                                if jexc != 0 { break; }
                            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_item)) or_break jbody))), jfm) {
                                l_min = jr_lmin(l_min, (jm_getXP_0(l_item) if jt(l_horizontal) else jm_getYP_0(l_item)));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                                l_max = jr_lmax(l_max, (jm_getX2_0(l_item) if jt(l_horizontal) else jm_getY2_0(l_item)));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                            }
                            }
                        }
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(l_max < l_min)), jfm) {
                            { return jr_tv(jl2d(((ji((jx(jm_cameraLeft_1(GDInstructionOperands__uget_state(this), jr_str(""))) or_break jbody) + jidiv(jm_SceneWindowWidth_0(GDInstructionOperands__uget_util(this)), 2)) if jt(l_horizontal) else ji((jx(jm_cameraTop_1(GDInstructionOperands__uget_state(this), jr_str(""))) or_break jbody) + jidiv(jm_SceneWindowHeight_0(GDInstructionOperands__uget_util(this)), 2))))), jfm); }
                        }
                        { return jr_tv(jd(jf((jd(jf(jl2d(l_max)) + jf(jl2d(l_min))))) / jf(jd(2.0))), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("DungeonGenerator::RoomID")) || jr_seq(jswitch_23, jr_str("DungeonGenerator::this.gdUtil.RoomID")) || jr_seq(jswitch_23, jr_str("DungeonGenerator::NeighborCount")) || jr_seq(jswitch_23, jr_str("DungeonGenerator::this.gdUtil.NeighborCount")) {
                    jm_collect_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), GDInstructionOperands__uget_other(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jd(0.0) if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jm_numericVariable_2(this, (jx(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))) or_break jbody), (jr_str("__DungeonGenerator.RoomID") if jt((jx(jm_endsWith_1(l_function, jr_str("RoomID"))) or_break jbody)) else jr_str("__DungeonGenerator.Neighbors")))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MinesweeperFunctions::NeighborCount")) || jr_seq(jswitch_23, jr_str("MinesweeperFunctions::this.gdUtil.NeighborCount")) {
                    jm_collect_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), GDInstructionOperands__uget_other(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jd(0.0) if jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)) else jm_numericVariable_2(this, (jx(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))) or_break jbody), GDInstructionOperands__sget_GRID_NEIGHBORS())), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Count")) {
                    { return jr_tv(jl2d(jm_countInstances_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), 1)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("")) || jr_seq(jswitch_23, jr_str("Variable")) || jr_seq(jswitch_23, jr_str("VariableNumber")) {
                    if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_contains_1(l_arg, jr_str("]["))) or_break jbody)) || jt((jx(jm_contains_1(l_arg, jr_str("]."))) or_break jbody)))) || jt((jx(jm_contains_1(l_arg, jr_str(".VariableString("))) or_break jbody)))) || jt((jx(jm_contains_1(l_arg, jr_str("[\""))) or_break jbody)))), jfm) {
                        { return jr_tv(jm_numericVariable_2(this, (jx(jm_scope_1(this, l_arg)) or_break jbody), (jx(jm_structurePath_1(this, l_arg)) or_break jbody)), jfm); }
                    }
                    { return jr_tv(jm_number_1(this, l_arg), jfm); }
                } else if jr_seq(jswitch_23, jr_str("GlobalVariable")) {
                    { return jr_tv(jm_numericVariable_2(this, GDInstructionOperands__uget_game(this), (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("GetArgumentAsNumber")) {
                    if true {
                        l_argument: i64 = jr_own(jm_trim_0((jx(jm_toString_0((jx(jm_getOrDefault_2(GDInstructionOperands__uget_arguments(this), (jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody), Integer__s_valueOf_1(0))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_argument);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv((jd(0.0) if jt((jx(jm_isEmpty_0(l_argument)) or_break jbody)) else Double__s_parseDouble_1(l_argument)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("SceneWindowWidth")) || jr_seq(jswitch_23, jr_str("CameraWidth")) {
                    { return jr_tv(jl2d(jm_SceneWindowWidth_0(GDInstructionOperands__uget_util(this))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ScreenHeight")) || jr_seq(jswitch_23, jr_str("SceneWindowHeight")) || jr_seq(jswitch_23, jr_str("CameraHeight")) {
                    { return jr_tv(jl2d(jm_SceneWindowHeight_0(GDInstructionOperands__uget_util(this))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MouseX")) || jr_seq(jswitch_23, jr_str("CursorX")) {
                    l_centerX = jd(jf(jl2d(jm_SceneWindowWidth_0(GDInstructionOperands__uget_util(this)))) / jf(jd(2.0)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_mouseLayerX, jm_cameraLayer_1(this, l_arg));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jd(jf(jd(jf((jx(jl2d(jm_projectedOrigin_2(GDInstructionOperands__uget_state(this), l_mouseLayerX, 1))) or_break jbody)) + jf(l_centerX))) + jf(jd(jf((jd(jf((jx(jl2d(jm_MouseX_0(GDInstructionOperands__uget_util(this)))) or_break jbody)) - jf(l_centerX)))) / jf(jm_cameraZoom_1(GDInstructionOperands__uget_state(this), l_mouseLayerX))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MouseY")) || jr_seq(jswitch_23, jr_str("CursorY")) {
                    l_centerY = jd(jf(jl2d(jm_SceneWindowHeight_0(GDInstructionOperands__uget_util(this)))) / jf(jd(2.0)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_mouseLayerY, jm_cameraLayer_1(this, l_arg));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jd(jf(jd(jf((jx(jl2d(jm_projectedOrigin_2(GDInstructionOperands__uget_state(this), l_mouseLayerY, 0))) or_break jbody)) + jf(l_centerY))) + jf(jd(jf((jd(jf((jx(jl2d(jm_MouseY_0(GDInstructionOperands__uget_util(this)))) or_break jbody)) - jf(l_centerY)))) / jf(jm_cameraZoom_1(GDInstructionOperands__uget_state(this), l_mouseLayerY))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("min")) || jr_seq(jswitch_23, jr_str("max")) {
                    l_divider = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_lhs = jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_divider)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_rhs = jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_divider + 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jr_dmin(l_lhs, l_rhs) if jt(jm_equals_1(jr_str("min"), l_function)) else jr_dmax(l_lhs, l_rhs)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("lerp")) {
                    l_weight = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_boundary = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_weight)) or_break jbody), jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_from = jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_boundary)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jd(jf(l_from) + jf(jd(jf((jd(jf((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_boundary + 1), l_weight)) or_break jbody))) or_break jbody)) - jf(l_from)))) * jf(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_weight + 1))) or_break jbody)))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("clamp")) {
                    l_last = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_first = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_last)) or_break jbody), jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jr_dmax((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_first + 1), l_last)) or_break jbody))) or_break jbody), jr_dmin((jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_last + 1))) or_break jbody))) or_break jbody), jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_first)) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("PinchGesture::CurrentCenterX")) || jr_seq(jswitch_23, jr_str("PinchGesture::this.gdUtil.CurrentCenterX")) {
                    { return jr_tv(jm_pinchCenter_2(GDInstructionOperands__uget_state(this), 1, (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("PinchGesture::CurrentCenterY")) || jr_seq(jswitch_23, jr_str("PinchGesture::this.gdUtil.CurrentCenterY")) {
                    { return jr_tv(jm_pinchCenter_2(GDInstructionOperands__uget_state(this), 0, (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("StartedTouchOrMouseCount")) || jr_seq(jswitch_23, jr_str("StartedTouchCount")) {
                    { return jr_tv(jl2d(jm_startedTouches_0(GDInstructionOperands__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("StartedTouchOrMouseId")) || jr_seq(jswitch_23, jr_str("StartedTouchId")) {
                    { return jr_tv(jl2d(jm_startedId_1(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("TouchX")) || jr_seq(jswitch_23, jr_str("TouchY")) {
                    jr_lset(&l_idExpression, l_arg);
                    jr_tpop(jfm);
                    l_touchSeparator = GDInstructionOperands__s_operator_2(l_idExpression, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    for jr_tv(jt(jb(l_touchSeparator >= 0)), jfm) {
                        jr_lset(&l_idExpression, jm_substring_2(l_idExpression, 0, l_touchSeparator));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_touchSeparator = GDInstructionOperands__s_operator_2(l_idExpression, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    l_touchId = jr_d2i(jm_number_1(this, l_idExpression));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jl2d(jm_touchCoordinate_2(GDInstructionOperands__uget_state(this), l_touchId, (jx(jm_equals_1(jr_str("TouchX"), l_function)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ToNumber")) {
                    jtry_26: {
                        { return jr_tv((jx(Double__s_parseDouble_1((jx(jm_text_1(this, l_arg)) or_break jtry_26))) or_break jtry_26), jfm); }
                    }
                    if jexc != 0 && (jr_catch(jcid_NumberFormatException)) {
                        l_invalid: i64 = jr_excTake(); defer jr_ldrop(&l_invalid); jr_tpop(jfm);
                        { return jd(0.0); }
                    }
                    if jexc != 0 { return 0; }
                } else if jr_seq(jswitch_23, jr_str("sqrt")) {
                    { return jr_tv(Math__s_sqrt_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("mod")) {
                    l_moduloComma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_divisor = jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_moduloComma + 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jd(0.0) if jt(jb(jf(l_divisor) == jf(jd(0.0)))) else jr_drem(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_moduloComma)) or_break jbody)), l_divisor)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("pow")) {
                    l_powerComma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(Math__s_pow_2((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_powerComma)) or_break jbody))) or_break jbody), jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_powerComma + 1))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("floor")) {
                    { return jr_tv(Math__s_floor_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ReadPixels::this.gdUtil.ReadPixelRed")) || jr_seq(jswitch_23, jr_str("ReadPixels::this.gdUtil.ReadPixelGreen")) || jr_seq(jswitch_23, jr_str("ReadPixels::this.gdUtil.ReadPixelBlue")) || jr_seq(jswitch_23, jr_str("ReadPixels::this.gdUtil.ReadPixelAlpha")) || jr_seq(jswitch_23, jr_str("ReadPixels::ReadPixelRed")) || jr_seq(jswitch_23, jr_str("ReadPixels::ReadPixelGreen")) || jr_seq(jswitch_23, jr_str("ReadPixels::ReadPixelBlue")) || jr_seq(jswitch_23, jr_str("ReadPixels::ReadPixelAlpha")) {
                    l_pixelComma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_px = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_pixelComma)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_py = jr_d2i(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_pixelComma + 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jl2d(jm_channel_3(GDInstructionOperands__uget_state(this), l_function, l_px, l_py)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("roundTo")) {
                    l_roundSeparator = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_precision = Math__s_pow_2(jd(10.0), jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_roundSeparator + 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jd(jf(Math__s_floor_1(jd(jf(jd(jf(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_roundSeparator)) or_break jbody))) * jf(l_precision))) + jf(jd(0.5))))) / jf(l_precision)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("round")) {
                    { return jr_tv(Math__s_floor_1(jd(jf(jm_number_1(this, l_arg)) + jf(jd(0.5)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ceil")) {
                    { return jr_tv(Math__s_ceil_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsX")) || jr_seq(jswitch_23, jr_str("ValuesOfMultipleObjects::AbsoluteCenterOfObjectsY")) || jr_seq(jswitch_23, jr_str("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsX")) || jr_seq(jswitch_23, jr_str("ValuesOfMultipleObjects::this.gdUtil.AbsoluteCenterOfObjectsY")) {
                    { return jr_tv(jm_groupCenter_2(this, l_arg, (jx(jm_endsWith_1(l_function, jr_str("X"))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("PlayingCard::Value")) || jr_seq(jswitch_23, jr_str("PlayingCard::this.gdUtil.Value")) || jr_seq(jswitch_23, jr_str("PlayingCard::SuiteId")) || jr_seq(jswitch_23, jr_str("PlayingCard::this.gdUtil.SuiteId")) {
                    { return jr_tv(GDInstructionOperands__s_cardNumber_2((jx(jm_number_1(this, l_arg)) or_break jbody), (jx(jm_replace_2((jx(jm_substring_1(l_function, ji((jx(jm_lastIndexOf_1(l_function, jr_str("::"))) or_break jbody) + 2))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("PlayingCard::Count")) || jr_seq(jswitch_23, jr_str("PlayingCard::this.gdUtil.Count")) {
                    { return jr_tv(jl2d(ji(GDInstructionOperands__sget_RANKS_PER_SUIT() * GDInstructionOperands__sget_SUITS())), jfm); }
                } else if jr_seq(jswitch_23, jr_str("RectangleMovement::DistanceToClosestEdge")) || jr_seq(jswitch_23, jr_str("RectangleMovement::this.gdUtil.DistanceToClosestEdge")) {
                    if true {
                        l_edgeSeparator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(l_edgeSeparator < 0)), jfm) {
                            { return jd(0.0); }
                        }
                        jm_rectangleObjects_1(this, (jx(jm_trim_0((jx(jm_substring_2(l_arg, 0, l_edgeSeparator)) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                            { return jd(0.0); }
                        }
                        l_center: i64 = jr_own(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this))); defer jr_ldrop(&l_center);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jm_rectangleObjects_1(this, (jx(jm_trim_0((jx(jm_substring_1(l_arg, ji(l_edgeSeparator + 1))) or_break jbody))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                            { return jd(0.0); }
                        }
                        { return jr_tv(GDInstructionOperands__s_distanceToClosestEdge_2(l_center, (jx(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("PlayingCard::MaxValue")) || jr_seq(jswitch_23, jr_str("PlayingCard::this.gdUtil.MaxValue")) {
                    { return jr_tv(jl2d(ji(GDInstructionOperands__sget_RANKS_PER_SUIT() - 1)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CurvedMovement::PathEndX")) || jr_seq(jswitch_23, jr_str("CurvedMovement::PathEndY")) || jr_seq(jswitch_23, jr_str("CurvedMovement::this.gdUtil.PathEndX")) || jr_seq(jswitch_23, jr_str("CurvedMovement::this.gdUtil.PathEndY")) {
                    { return jr_tv(jm_endpoint_2((jx(jgetf_curves(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody), (jx(jm_endsWith_1(l_function, jr_str("X"))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("XFromAngleAndDistance")) || jr_seq(jswitch_23, jr_str("YFromAngleAndDistance")) {
                    if true {
                        l_splitAt: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(l_splitAt < 0)), jfm) {
                            jthrow(IllegalArgumentException__new_1(jr_str("Expected angle and distance")));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        l_radians: i64 = Math__s_toRadians_1(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_splitAt)) or_break jbody)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_distance: i64 = jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_splitAt + 1))) or_break jbody));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jd(jf(l_distance) * jf(((Math__s_cos_1(l_radians) if jt(jm_startsWith_1(l_function, jr_str("X"))) else Math__s_sin_1(l_radians))))), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("Choose::RandomNumber")) || jr_seq(jswitch_23, jr_str("Choose::this.gdUtil.RandomNumber")) {
                    { return jr_tv(GDInstructionOperands__s_parseChoice_1((jx(jm_choose_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("RandomWithStep")) {
                    l_stepSeparator = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_limitSeparator = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_stepSeparator)) or_break jbody), jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jl2d(jm_RandomWithStep_b_3(GDInstructionOperands__uget_util(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_limitSeparator)) or_break jbody))) or_break jbody)), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_limitSeparator + 1), l_stepSeparator)) or_break jbody))) or_break jbody)), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_stepSeparator + 1))) or_break jbody))) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Noise::Seed")) || jr_seq(jswitch_23, jr_str("Noise::this.gdUtil.Seed")) {
                    { return jr_tv(jl2d(jm_seed_0((jx(jgetf_noise(GDInstructionOperands__uget_state(this))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Noise::Simplex2")) || jr_seq(jswitch_23, jr_str("Noise::this.gdUtil.Simplex2")) {
                    if true {
                        l_noiseSeparator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jm_noise2d_3(GDInstructionOperands__uget_state(this), jr_str(""), (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_noiseSeparator)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_noiseSeparator + 1))) or_break jbody))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("Noise::Noise2d")) || jr_seq(jswitch_23, jr_str("Noise::this.gdUtil.Noise2d")) {
                    if true {
                        l_noiseSecondComma: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_noiseFirstComma: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_noiseSecondComma)) or_break jbody), jr_str(","));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_generator: i64 = jr_own(jm_text_1(this, (jx(jm_substring_2(l_arg, 0, l_noiseFirstComma)) or_break jbody))); defer jr_ldrop(&l_generator);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv(jm_noise2d_3(GDInstructionOperands__uget_state(this), l_generator, (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_noiseFirstComma + 1), l_noiseSecondComma)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_noiseSecondComma + 1))) or_break jbody))) or_break jbody)), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("ExtendedMath::Map")) || jr_seq(jswitch_23, jr_str("ExtendedMath::this.gdUtil.Map")) {
                    if true {
                        l_numbers: i64 = jr_own(jr_newArray(5)); defer jr_ldrop(&l_numbers);
                        jr_tpop(jfm);
                        l_end: i64 = jm_length_0(l_arg);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if true {
                            l_index: i64 = 4; jr_tpop(jfm);
                            jfirst_28 := true;
                            for {
                                if !jfirst_28 {
                                    l_index = ji(l_index - 1); jr_tpop(jfm);
                                }
                                jfirst_28 = false;
                                if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                            l_start: i64 = GDInstructionOperands__s_operator_2((jx(jm_substring_2(l_arg, 0, l_end)) or_break jbody), jr_str(","));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jr_aset(l_numbers, l_index, (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, ji(l_start + 1), l_end)) or_break jbody))) or_break jbody));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_end = l_start;
                            jr_tpop(jfm);
                            }
                        }
                        if jr_tv(jt(jb(jf(jr_aget(l_numbers, 2)) == jf((jx(jr_aget(l_numbers, 1)) or_break jbody)))), jfm) {
                            { return jr_tv(jr_aget(l_numbers, 3), jfm); }
                        }
                        { return jr_tv(jd(jf(jr_aget(l_numbers, 3)) + jf(jd(jf(jd(jf((jd(jf(jr_aget(l_numbers, 0)) - jf(jr_aget(l_numbers, 1))))) * jf((jd(jf(jr_aget(l_numbers, 4)) - jf(jr_aget(l_numbers, 3))))))) / jf((jd(jf(jr_aget(l_numbers, 2)) - jf(jr_aget(l_numbers, 1)))))))), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("RandomFloat")) {
                    { return jr_tv(jm_RandomFloat_1(GDInstructionOperands__uget_util(this), (jx(jm_number_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("RandomFloatInRange")) {
                    l_floatComma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jm_RandomFloatInRange_2(GDInstructionOperands__uget_util(this), (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_floatComma)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_floatComma + 1))) or_break jbody))) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("RandomInRange")) {
                    l_comma = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(jl2d(jm_RandomInRange_2(GDInstructionOperands__uget_util(this), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_comma)) or_break jbody))) or_break jbody)), jr_d2i((jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_comma + 1))) or_break jbody))) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Random")) {
                    { return jr_tv(jl2d(jm_Random_1(GDInstructionOperands__uget_util(this), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("DialogueTree::OptionsCount")) || jr_seq(jswitch_23, jr_str("DialogueTree::this.gdUtil.OptionsCount")) {
                    { return jr_tv(jl2d(jm_optionCount_0((jx(jgetf_dialogue(GDInstructionOperands__uget_state(this))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("AngleDifference")) {
                    l_angleSeparator = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv(Math__s_IEEEremainder_2(jd(jf((jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_angleSeparator)) or_break jbody))) or_break jbody)) - jf(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_angleSeparator + 1))) or_break jbody)))), jd(360.0)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("exp")) {
                    { return jr_tv(Math__s_exp_1(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("abs")) {
                    { return jr_tv(jr_dabs(jm_number_1(this, l_arg)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MousePointerLock::MovementX")) || jr_seq(jswitch_23, jr_str("MousePointerLock::this.gdUtil.MovementX")) || jr_seq(jswitch_23, jr_str("MousePointerLock::MovementY")) || jr_seq(jswitch_23, jr_str("MousePointerLock::this.gdUtil.MovementY")) {
                    jm_hover_2((jx(jgetf_relativePointer(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_MouseX_0(GDInstructionOperands__uget_util(this))) or_break jbody), (jx(jm_MouseY_0(GDInstructionOperands__uget_util(this))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jgetf_dx(jgetf_relativePointer(GDInstructionOperands__uget_state(this))) if jt(jm_endsWith_1(l_function, jr_str("MovementX"))) else jgetf_dy(jgetf_relativePointer(GDInstructionOperands__uget_state(this)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MousePointerLock::TouchSpeedFactor")) || jr_seq(jswitch_23, jr_str("MousePointerLock::this.gdUtil.TouchSpeedFactor")) {
                    { return jr_tv(jgetf_touchSpeed(jgetf_relativePointer(GDInstructionOperands__uget_state(this))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("MousePointerLock::TouchX")) || jr_seq(jswitch_23, jr_str("MousePointerLock::this.gdUtil.TouchX")) || jr_seq(jswitch_23, jr_str("MousePointerLock::TouchY")) || jr_seq(jswitch_23, jr_str("MousePointerLock::this.gdUtil.TouchY")) {
                    { return jr_tv(jl2d(jm_touchCoordinate_2(GDInstructionOperands__uget_state(this), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody)), (jx(jm_endsWith_1(l_function, jr_str("TouchX"))) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("WithThreeJS::this.gdUtil.CameraAngle")) {
                    jr_lset(&l_axis, jm_text_1(this, l_arg));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_equals_1(jr_str("X"), l_axis)) or_break jbody)), jfm) {
                        { return jr_tv(jd(-jf(Math__s_IEEEremainder_2(jgetf_cameraPitch(GDInstructionOperands__uget_state(this)), jd(360.0)))), jfm); }
                    }
                    if jr_tv(jt((jx(jm_equals_1(jr_str("Y"), l_axis)) or_break jbody)), jfm) {
                        { return jr_tv(Math__s_IEEEremainder_2(jgetf_cameraYaw(GDInstructionOperands__uget_state(this)), jd(360.0)), jfm); }
                    }
                    jthrow(UnsupportedOperationException__new_1(jr_concat(jr_str("Camera axis "), l_axis)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else if jr_seq(jswitch_23, jr_str("TimerElapsedTime")) {
                    { return jr_tv(jm_timerSeconds_1(GDInstructionOperands__uget_state(this), (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Raycaster3D::IntersectionX")) || jr_seq(jswitch_23, jr_str("Raycaster3D::this.gdUtil.IntersectionX")) {
                    { return jr_tv(jgetf_intersectionX(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Raycaster3D::IntersectionY")) || jr_seq(jswitch_23, jr_str("Raycaster3D::this.gdUtil.IntersectionY")) {
                    { return jr_tv(jgetf_intersectionY(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ColorConversion::Hue")) || jr_seq(jswitch_23, jr_str("ColorConversion::this.gdUtil.Hue")) {
                    { return jr_tv(jd(jf(jgetf_hue(Hsl__new_1((jx(GDInstruction__s_tintColor_1((jx(jm_text_1(this, l_arg)) or_break jbody))) or_break jbody)))) * jf(jd(360.0))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ColorConversion::Saturation")) || jr_seq(jswitch_23, jr_str("ColorConversion::this.gdUtil.Saturation")) {
                    { return jr_tv(jd(jf(jgetf_saturation(Hsl__new_1((jx(GDInstruction__s_tintColor_1((jx(jm_text_1(this, l_arg)) or_break jbody))) or_break jbody)))) * jf(jd(100.0))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ColorConversion::Lightness")) || jr_seq(jswitch_23, jr_str("ColorConversion::this.gdUtil.Lightness")) {
                    { return jr_tv(jd(jf(jgetf_lightness(Hsl__new_1((jx(GDInstruction__s_tintColor_1((jx(jm_text_1(this, l_arg)) or_break jbody))) or_break jbody)))) * jf(jd(100.0))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("LinkTools::CostSum")) || jr_seq(jswitch_23, jr_str("LinkTools::this.gdUtil.CostSum")) {
                    jm_collect_2(this, (jx(jm_trim_0(l_arg)) or_break jbody), GDInstructionOperands__uget_other(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                        { return jd(0.0); }
                    }
                    { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))) or_break jbody), GDLinkedGrid__sget_DISTANCE()), jfm); }
                } else if jr_seq(jswitch_23, jr_str("FPS::FPS")) || jr_seq(jswitch_23, jr_str("FPS::PreciseFPS")) {
                    { return jr_tv(jm_frameRate_0(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("TimeDelta")) {
                    { return jr_tv(jm_TimeDelta_0(GDInstructionOperands__uget_util(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("SoundChannelVolume")) || jr_seq(jswitch_23, jr_str("MusicChannelVolume")) {
                    if true {
                        l_volumeChannel: i64 = jr_own(jm_get_1((((jx(jgetf_soundChannels(GDInstructionOperands__uget_game(this))) or_break jbody) if jt(jm_equals_1(jr_str("SoundChannelVolume"), l_function)) else (jx(jgetf_musicChannels(GDInstructionOperands__uget_game(this))) or_break jbody))), Integer__s_valueOf_1(jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody))))); defer jr_ldrop(&l_volumeChannel);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        { return jr_tv((jd(0.0) if jt(jb(l_volumeChannel == 0)) else jd(jf(jl2d(jgetf_volume(l_volumeChannel))) + jf(jgetf_volumeFraction(l_volumeChannel)))), jfm); }
                    }
                } else if jr_seq(jswitch_23, jr_str("MusicChannelPlayingOffset")) {
                    jr_lset(&l_music, jm_get_1((jx(jgetf_musicChannels(GDInstructionOperands__uget_game(this))) or_break jbody), Integer__s_valueOf_1(jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    { return jr_tv((jd(0.0) if jt(jb(l_music == 0)) else jd(jf(jl2d(jm_getMediaTime_0((jx(jgetf_player(l_music)) or_break jbody)))) / jf(jd(1000000.0)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("TimeFromStart")) {
                    { return jr_tv(jd(jf(jl2d(jm_sceneTime_0(GDInstructionOperands__uget_state(this)))) * jf(jd(0.001))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("TimeScale")) {
                    { return jr_tv(jgetf_timeScale(GDInstructionOperands__uget_state(this)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("LayerTimeScale")) {
                    { return jr_tv(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_layerTimeScale(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody), Double__s_valueOf_1(jd(1.0)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("Time")) {
                    { return jr_tv(jl2d(jm_Time_1(GDInstructionOperands__uget_util(this), (jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraZoom")) {
                    { return jr_tv(jm_cameraZoom_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraX")) || jr_seq(jswitch_23, jr_str("CameraCenterX")) {
                    { return jr_tv(jd(jf((jx(jl2d(jm_cameraLeft_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody)))) or_break jbody)) + jf(jd(jf(jl2d(jm_SceneWindowWidth_0(GDInstructionOperands__uget_util(this)))) / jf(jd(2.0))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraY")) || jr_seq(jswitch_23, jr_str("CameraCenterY")) {
                    { return jr_tv(jd(jf((jx(jl2d(jm_cameraTop_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody)))) or_break jbody)) + jf(jd(jf(jl2d(jm_SceneWindowHeight_0(GDInstructionOperands__uget_util(this)))) / jf(jd(2.0))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraRotation")) || jr_seq(jswitch_23, jr_str("VueRotation")) || jr_seq(jswitch_23, jr_str("CameraAngle")) {
                    { return jr_tv(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_cameraAngles(GDInstructionOperands__uget_state(this))) or_break jbody), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody), Double__s_valueOf_1(jd(0.0)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraBorderLeft")) {
                    { return jr_tv(jl2d(jm_cameraLeft_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraBorderTop")) {
                    { return jr_tv(jl2d(jm_cameraTop_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraBorderRight")) {
                    { return jr_tv(jl2d(ji((jx(jm_cameraLeft_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody))) or_break jbody) + jm_SceneWindowWidth_0(GDInstructionOperands__uget_util(this)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("CameraBorderBottom")) {
                    { return jr_tv(jl2d(ji((jx(jm_cameraTop_1(GDInstructionOperands__uget_state(this), (jx(jm_cameraLayer_1(this, l_arg)) or_break jbody))) or_break jbody) + jm_SceneWindowHeight_0(GDInstructionOperands__uget_util(this)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("ArrayTools::IndexOf")) || jr_seq(jswitch_23, jr_str("ArrayTools::this.gdUtil.IndexOf")) {
                    l_splitAt = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_splitAt < 0)), jfm) {
                        { return jl2d((-1)); }
                    }
                    jr_lset(&l_sourceName, GDInstructionOperands__s_path_1((jx(jm_trim_0((jx(jm_substring_2(l_arg, 0, l_splitAt)) or_break jbody))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_items, jm_get_2(GDInstructionOperands__uget_variables(this), (jx(jm_scope_1(this, l_sourceName)) or_break jbody), l_sourceName));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_items)) or_break jbody))) or_break jbody))), jfm) {
                        { return jl2d((-1)); }
                    }
                    l_sought = jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_splitAt + 1))) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_at: i64 = 0; jr_tpop(jfm);
                        jfirst_29 := true;
                        for {
                            if !jfirst_29 {
                                l_at = ji(l_at + 1); jr_tpop(jfm);
                            }
                            jfirst_29 = false;
                            if !jr_tv(jt(jb(l_at < (jx(Array__s_getLength_1(l_items)) or_break jbody))), jfm) { break; }
                        l_item: i64 = jr_own(Array__s_get_2(l_items, l_at)); defer jr_ldrop(&l_item);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jt(jb(jisa(jclass(l_item), jcid_Number))) && jt(jb(jf((jx(jm_doubleValue_0((l_item))) or_break jbody)) == jf(l_sought))))), jfm) {
                            { return jr_tv(jl2d(l_at), jfm); }
                        }
                        }
                    }
                    { return jl2d((-1)); }
                } else if jr_seq(jswitch_23, jr_str("Inventory::Count")) || jr_seq(jswitch_23, jr_str("Inventories::ItemCount")) || jr_seq(jswitch_23, jr_str("Inventories::this.gdUtil.ItemCount")) || jr_seq(jswitch_23, jr_str("Inventories::ItemCapacity")) || jr_seq(jswitch_23, jr_str("Inventories::this.gdUtil.ItemCapacity")) {
                    l_separator = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_separator < 0)), jfm) {
                        { return jd(0.0); }
                    }
                    jr_lset(&l_inventoryName, jm_text_1(this, (jx(jm_substring_2(l_arg, 0, l_separator)) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_itemName, jm_text_1(this, (jx(jm_substring_1(l_arg, ji(l_separator + 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt((jx(jm_isEmpty_0(l_itemName)) or_break jbody)), jfm) {
                        { return jd(0.0); }
                    }
                    { return jr_tv(jm_numericVariable_2(this, GDInstructionOperands__uget_scene(this), jr_concat(jr_concat(jr_concat(jr_concat(jr_str("Inventories."), l_inventoryName), jr_str(".")), l_itemName), ((jr_str(".Capacity") if jt((jx(jm_endsWith_1(l_function, jr_str("ItemCapacity"))) or_break jbody)) else jr_str(".Count"))))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("SceneInstancesCount")) {
                    { return jr_tv(jl2d(jm_countInstances_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), 0)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("PickedInstancesCount")) {
                    { return jr_tv(jl2d(jm_countInstances_2(this, (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody), 1)), jfm); }
                } else if jr_seq(jswitch_23, jr_str("VariableChildCount")) {
                    { return jr_tv(jl2d(jm_count_2(GDInstructionOperands__uget_variables(this), (jx(jm_scope_1(this, l_arg)) or_break jbody), ((jx(jm_structurePath_1(this, l_arg)) or_break jbody) if jt((jx(jm_contains_1(l_arg, jr_str("]["))) or_break jbody)) else (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody)))), jfm); }
                } else if jr_seq(jswitch_23, jr_str("GlobalVariableChildCount")) {
                    { return jr_tv(jl2d(jm_count_2(GDInstructionOperands__uget_variables(this), GDInstructionOperands__uget_game(this), (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody))), jfm); }
                } else {
                    l_dot = String__m_indexOfChar_1(l_function, 46);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_dot > 0)), jfm) {
                        l_name: i64 = jr_own(jm_substring_2(l_function, 0, l_dot)); defer jr_ldrop(&l_name);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_method: i64 = jr_own(jm_substring_1(l_function, ji(l_dot + 1))); defer jr_ldrop(&l_method);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_layer: i64 = 0; defer jr_ldrop(&l_layer);
                        if jr_tv(jt(jb(jt(jb(GDInstructionOperands__uget_selected(this) < (jx(jm_size_0(GDInstructionOperands__uget_selection(this))) or_break jbody))) && jt((jx(jm_equals_1(l_name, (jx(jgetf_name(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this))))) or_break jbody))) or_break jbody)))), jfm) {
                            jr_lset(&l_layer, jm_get_1(GDInstructionOperands__uget_selection(this), GDInstructionOperands__uget_selected(this)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        } else {
                            jm_collect_2(this, l_name, GDInstructionOperands__uget_other(this));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                                { return jd(0.0); }
                            }
                            jr_lset(&l_layer, jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                        }
                        l_behaviorSeparator: i64 = jm_indexOf_1(l_method, jr_str("::"));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb((jx(jgetf_dialogueBox(l_layer)) or_break jbody) != (jx(GDDialogueBox__sget_EMPTY()) or_break jbody))), jfm) {
                            if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("LineCount"))) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_lineCount_0((jx(jgetf_dialogueBox(l_layer)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("CurrentLineIndex"))) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_lineIndex_0((jx(jgetf_dialogueBox(l_layer)) or_break jbody))), jfm); }
                            }
                        }
                        if jr_tv(jt(jb(jt(jb((jx(jgetf_weaponHud(l_layer)) or_break jbody) != (jx(GDWeaponHud__sget_EMPTY()) or_break jbody))) && jt((jx(jm_equals_1(l_method, jr_str("ActiveSlot"))) or_break jbody)))), jfm) {
                            { return jr_tv(jl2d(jm_selected_0((jx(jgetf_weaponHud(l_layer)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("FireBullet::"))) or_break jbody)), jfm) {
                            l_stat: i64 = jr_own(GDInstructionOperands__s_term_1((jx(jm_substring_1(l_method, (jx(jm_length_0(jr_str("FireBullet::"))) or_break jbody))) or_break jbody))); defer jr_ldrop(&l_stat);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_equals_1(l_stat, jr_str("ReloadTimeLeft"))) or_break jbody)), jfm) {
                                { return jr_tv(jr_dmax(jd(0.0), jd(jf((jx(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_str("__behavior.FireBullet.ReloadDuration"))) or_break jbody)) - jf(jm_readObjectTimer_2(GDInstructionOperands__uget_state(this), l_layer, jr_str("__FireBullet.ReloadingTimer"))))), jfm); }
                            }
                            if jr_tv(jt(jb(jt(jb(jt(jb(jt((jx(jm_equals_1(l_stat, jr_str("ShotsPerReload"))) or_break jbody)) || jt((jx(jm_equals_1(l_stat, jr_str("ShotsBeforeNextReload"))) or_break jbody)))) || jt((jx(jm_equals_1(l_stat, jr_str("AmmoQuantity"))) or_break jbody)))) || jt((jx(jm_equals_1(l_stat, jr_str("ReloadDuration"))) or_break jbody)))), jfm) {
                                { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(jr_str("__behavior.FireBullet."), l_stat)), jfm); }
                            }
                        }
                        if jr_tv(jt(jb((jx(jgetf_upgradePicker(l_layer)) or_break jbody) != (jx(GDUpgradePicker__sget_EMPTY()) or_break jbody))), jfm) {
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("RerollCount"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("this.gdUtil.RerollCount"))) or_break jbody)))), jfm) {
                                { return jr_tv(jl2d(jgetf_rerolls(jgetf_upgradePicker(l_layer))), jfm); }
                            }
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("CardCount"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("this.gdUtil.CardCount"))) or_break jbody)))), jfm) {
                                { return jr_tv(jl2d(jm_count_0((jx(jgetf_upgradePicker(l_layer)) or_break jbody))), jfm); }
                            }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("PlayingCard::"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_behaviorValue_3(this, l_layer, l_function, l_arg), jfm); }
                        }
                        if jr_tv(jt(jb(jt(jb(jt(jb(l_behaviorSeparator > 0)) && jt((jx(jm_endsWith_1(l_method, jr_str("Id"))) or_break jbody)))) && jt((jx(jm_isEmpty_0(l_arg)) or_break jbody)))), jfm) {
                            l_behavior: i64 = jr_own(jm_substring_2(l_method, 0, ji(l_behaviorSeparator + 2))); defer jr_ldrop(&l_behavior);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_property: i64 = jr_own(GDInstructionOperands__s_term_1((jx(jm_substring_1(l_method, ji(l_behaviorSeparator + 2))) or_break jbody))); defer jr_ldrop(&l_property);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_concat(l_behavior, l_property)), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("TweenBehavior::Progress"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("TweenBehavior::this.gdUtil.Progress"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_progress_3((jx(jgetf_tweens(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, (jx(jm_text_1(this, l_arg)) or_break jbody), (jx(jm_sceneTime_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("JoystickAngle"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("JoystickForce"), l_method)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("StickAngle"), l_method)) or_break jbody)))), jfm) {
                            { return jr_tv(jm_joystick_2(GDInstructionOperands__uget_state(this), l_layer, jnot((jx(jm_equals_1(jr_str("JoystickForce"), l_method)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("StickForce"), l_method)) or_break jbody)) && jt(jb(jisa(jclass((jx(jgetf_gdObject(l_layer)) or_break jbody)), jcid_SoftJoystickInterface))))), jfm) {
                            { return jr_tv(jm_joystick_2(GDInstructionOperands__uget_state(this), l_layer, 0), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("PlatformerObject::MaxSpeed"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("PlatformerObject::this.gdUtil.MaxSpeed"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_maximumSpeed_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("PlatformerObject::"))) or_break jbody)), jfm) {
                            l_setting: i64 = jr_own(jm_replace_2((jx(jm_substring_1(l_method, ji(l_behaviorSeparator + 2))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))); defer jr_ldrop(&l_setting);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            jsw_30: {
                                jswitch_30 := jr_own(l_setting); defer jr_ldrop(&jswitch_30); jr_tpop(jfm);
                                if jr_seq(jswitch_30, jr_str("Gravity")) {
                                    { return jr_tv(jm_gravity_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                                } else if jr_seq(jswitch_30, jr_str("MaxFallingSpeed")) {
                                    { return jr_tv(jm_maxFall_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                                } else if jr_seq(jswitch_30, jr_str("JumpSustainTime")) {
                                    { return jr_tv(jm_sustain_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                                } else if jr_seq(jswitch_30, jr_str("JumpSpeed")) {
                                    { return jr_tv(jm_jumpSpeed_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                                }
                            }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("PlatformerEvaluator::"))) or_break jbody)), jfm) {
                            l_measurement: i64 = jr_own(jm_replace_2((jx(jm_substring_1(l_method, ji(l_behaviorSeparator + 2))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))); defer jr_ldrop(&l_measurement);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_jumpSeparator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_measurement, jr_str("JumpPeakY"))) or_break jbody)) || jt((jx(jm_equals_1(l_measurement, jr_str("JumpPeakTime"))) or_break jbody)))), jfm) {
                                { return jr_tv(jm_evaluateJump_4((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, l_measurement, jd(0.0), (jx(jm_number_1(this, l_arg)) or_break jbody)), jfm); }
                            }
                            if jr_tv(jt(jb(jt(jb(l_jumpSeparator >= 0)) && jt((jb(jt(jb(jt((jx(jm_equals_1(l_measurement, jr_str("JumpY"))) or_break jbody)) || jt((jx(jm_equals_1(l_measurement, jr_str("JumpUpTime"))) or_break jbody)))) || jt((jx(jm_equals_1(l_measurement, jr_str("JumpDownTime"))) or_break jbody))))))), jfm) {
                                { return jr_tv(jm_evaluateJump_4((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, l_measurement, (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_jumpSeparator)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_jumpSeparator + 1))) or_break jbody))) or_break jbody)), jfm); }
                            }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_method, jr_str("::CurrentSpeed"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_method, jr_str("::this.gdUtil.CurrentSpeed"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_horizontalSpeed_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_method, jr_str("Physics2::"))) or_break jbody)) || jt((jx(jm_startsWith_1(l_method, jr_str("Physics2Behavior::"))) or_break jbody)))), jfm) {
                            l_property: i64 = jr_own(jm_replace_2((jx(jm_substring_1(l_method, ji((jx(jm_indexOf_1(l_method, jr_str("::"))) or_break jbody) + 2))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))); defer jr_ldrop(&l_property);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("TimeScale"))) or_break jbody)), jfm) {
                                { return jr_tv(jm_timeScale_0((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                            }
                            if jr_tv(jt(jb(jt((jx(jm_contains_1(l_property, jr_str("Joint"))) or_break jbody)) && jt(jnot((jx(jm_equals_1(l_property, jr_str("JointReactionForce"))) or_break jbody))))), jfm) {
                                { return jr_tv(jm_jointValue_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_property, jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("Mass"))) or_break jbody)), jfm) {
                                { return jr_tv(jm_mass_1((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("MassCenterX"))) or_break jbody)), jfm) {
                                { return jr_tv(jm_massCenter_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 1), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("MassCenterY"))) or_break jbody)), jfm) {
                                { return jr_tv(jm_massCenter_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 0), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("LinearVelocityAngle"))) or_break jbody)), jfm) {
                                if jr_tv(jt(jnot((jx(jm_ready_0((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody))), jfm) {
                                    { return jd(0.0); }
                                }
                                { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2((jx(jm_velocity_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 0)) or_break jbody), jm_velocity_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 1))), jfm); }
                            }
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("LinearVelocity"))) or_break jbody)) || jt((jx(jm_equals_1(l_property, jr_str("LinearVelocityLength"))) or_break jbody)))), jfm) {
                                if jr_tv(jt(jnot((jx(jm_ready_0((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody))), jfm) {
                                    { return jd(0.0); }
                                }
                                { return jr_tv(Math__s_hypot_2((jx(jm_velocity_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 1)) or_break jbody), jm_velocity_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, 0)), jfm); }
                            }
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("LinearVelocityX"))) or_break jbody)) || jt((jx(jm_equals_1(l_property, jr_str("LinearVelocityY"))) or_break jbody)))), jfm) {
                                if jr_tv(jt((jx(jm_ready_0((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody)), jfm) {
                                    { return jr_tv(jm_velocity_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, (jx(jm_endsWith_1(l_property, jr_str("X"))) or_break jbody)), jfm); }
                                }
                            }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_endsWith_1(l_method, jr_str("::JointReactionForce"))) or_break jbody)) || jt((jx(jm_endsWith_1(l_method, jr_str("::this.gdUtil.JointReactionForce"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_reactionForce_1((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), jr_d2i((jx(jm_number_1(this, l_arg)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("RectangleMovement::"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_value_1((jx(jgetf_rectanglePath(l_layer)) or_break jbody), (jx(jm_replace_2((jx(jm_substring_1(l_method, ji((jx(String__m_lastIndexOfChar_1(l_method, 58)) or_break jbody) + 1))) or_break jbody), jr_str("this.gdUtil."), jr_str(""))) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_method, jr_str("SpeedPathMovement::"))) or_break jbody)) && jt((jx(jm_endsWith_1(l_method, jr_str("MovementAngle"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_angle_1((jx(jgetf_curves(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_startsWith_1(l_method, jr_str("SpeedPathMovement::"))) or_break jbody)) && jt((jx(jm_endsWith_1(l_method, jr_str("Speed"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_speed_1((jx(jgetf_curves(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("TopDownMovement::Angle"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("TopDownMovement::this.gdUtil.Angle"), l_method)) or_break jbody)))), jfm) {
                            { return jr_tv(jm_angle_1((jx(jgetf_topDown(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("Territory::Completion"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("Territory::this.gdUtil.Completion"))) or_break jbody)))), jfm) {
                            { return jr_tv(jl2d(jm_completion_0((jx(jgetf_field(l_layer)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_startsWith_1(l_method, jr_str("MarchingSquaresBehavior::"))) or_break jbody)), jfm) {
                            l_fieldMethod: i64 = jr_own(GDInstructionOperands__s_term_1((jx(jm_substring_1(l_method, ji((jx(jm_indexOf_1(l_method, jr_str("::"))) or_break jbody) + 2))) or_break jbody))); defer jr_ldrop(&l_fieldMethod);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("CellWidth"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jm_cellWidth_0((jx(jgetf_field(l_layer)) or_break jbody)), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("CellHeight"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jm_cellHeight_0((jx(jgetf_field(l_layer)) or_break jbody)), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("ContourThreshold"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jm_threshold_0((jx(jgetf_field(l_layer)) or_break jbody)), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("DimensionX"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_columns_0((jx(jgetf_field(l_layer)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("DimensionY"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_rows_0((jx(jgetf_field(l_layer)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("AreaLeft"), l_fieldMethod)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("AreaTop"), l_fieldMethod)) or_break jbody)))), jfm) {
                                { return jd(0.0); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("AreaRight"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_width_0((jx(jgetf_field(l_layer)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("AreaBottom"), l_fieldMethod)) or_break jbody)), jfm) {
                                { return jr_tv(jl2d(jm_height_0((jx(jgetf_field(l_layer)) or_break jbody))), jfm); }
                            }
                            if jr_tv(jt(jb(jt(jb(jt((jx(jm_equals_1(jr_str("NormalX"), l_fieldMethod)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("NormalY"), l_fieldMethod)) or_break jbody)))) || jt((jx(jm_equals_1(jr_str("NormalZ"), l_fieldMethod)) or_break jbody)))), jfm) {
                                l_normalSeparator: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                                { return jr_tv(jm_normal_3((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_normalSeparator)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_normalSeparator + 1))) or_break jbody))) or_break jbody), ji((jx(jm_charAt_1(l_fieldMethod, 6)) or_break jbody) - 88)), jfm); }
                            }
                            if jr_tv(jt((jx(jm_equals_1(jr_str("FieldValue"), l_fieldMethod)) or_break jbody)), jfm) {
                                l_pointComma: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                                jr_tpop(jfm);
                                if jexc != 0 { return 0; }
                                { return jr_tv(jm_valueAt_2((jx(jgetf_field(l_layer)) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_pointComma)) or_break jbody))) or_break jbody), (jx(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_pointComma + 1))) or_break jbody))) or_break jbody)), jfm); }
                            }
                        }
                        if jr_tv(jt(jb(jt(jb(jt((jx(jm_contains_1(l_method, jr_str("::"))) or_break jbody)) && jt(jnot((jx(jm_startsWith_1(l_method, jr_str("DraggableSliderControl::"))) or_break jbody))))) && jt(jnot((jx(jm_startsWith_1(l_method, jr_str("Physics2::this.gdUtil.LinearVelocity"))) or_break jbody))))), jfm) {
                            { return jr_tv(jm_behaviorValue_3(this, l_layer, l_function, l_arg), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("Charges"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("this.gdUtil.Charges"))) or_break jbody)))), jfm) {
                            { return jr_tv(jl2d(jm_charges_1((jx(jgetf_abilities(l_layer)) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("ForceLength"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_speed_1((jx(jgetf_eventForces(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_method, jr_str("ForceX"))) or_break jbody)) || jt((jx(jm_equals_1(l_method, jr_str("ForceY"))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_component_3((jx(jgetf_eventForces(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, (jx(jm_equals_1(l_method, jr_str("ForceX"))) or_break jbody), (jx(jm_frameIndex_0(GDInstructionOperands__uget_state(this))) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("ForceAngle"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_angle_1((jx(jgetf_eventForces(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("ObjectTimerElapsedTime"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_readObjectTimer_2(GDInstructionOperands__uget_state(this), l_layer, (jx(jm_text_1(this, l_arg)) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("AngleToObject"))) or_break jbody)), jfm) {
                            jm_collect_2(this, (jx(jm_trim_0(l_arg)) or_break jbody), GDInstructionOperands__uget_other(this));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                                { return jd(0.0); }
                            }
                            l_center: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_center);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jl2d(ji(jm_CenterY_0(l_center) - (jx(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jl2d(ji(jm_CenterX_0(l_center) - jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("AngleToPosition"))) or_break jbody)), jfm) {
                            l_angleSeparatorForPoint: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(Math__s_toDegrees_1(Math__s_atan2_2(jd(jf(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_angleSeparatorForPoint + 1))) or_break jbody))) - jf((jx(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody))), jd(jf(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_angleSeparatorForPoint)) or_break jbody))) - jf(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("VariableChildCount"))) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_count_2(GDInstructionOperands__uget_variables(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), (jx(GDInstructionOperands__s_path_1(l_arg)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("Sprite"))) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_layer)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("XOffset"))) or_break jbody)), jfm) {
                            { return jr_tv(jgetf_textureOffsetX(l_layer), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("YOffset"))) or_break jbody)), jfm) {
                            { return jr_tv(jgetf_textureOffsetY(l_layer), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("ClaimedReward"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_str("ClaimedAmount")), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("ActiveSlot"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), jr_str("ActiveSlotNum")), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(l_method, jr_str("Variable"))) or_break jbody)), jfm) {
                            { return jr_tv(jm_numericVariable_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_arg), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::this.gdUtil.LinearVelocityX"), l_method)) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_isMovingX_0(l_layer)), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("Physics2::this.gdUtil.LinearVelocityY"), l_method)) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_isMovingY_0(l_layer)), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("DistanceToPosition"), l_method)) or_break jbody)), jfm) {
                            l_distanceComma: i64 = GDInstructionOperands__s_operator_2(l_arg, jr_str(","));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(Math__s_hypot_2(jd(jf(jm_number_1(this, (jx(jm_substring_2(l_arg, 0, l_distanceComma)) or_break jbody))) - jf((jx(jl2d(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))) or_break jbody))), jd(jf(jm_number_1(this, (jx(jm_substring_1(l_arg, ji(l_distanceComma + 1))) or_break jbody))) - jf(jl2d(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody)))))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("Distance"), l_method)) or_break jbody)), jfm) {
                            jm_collect_2(this, l_arg, GDInstructionOperands__uget_other(this));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody)), jfm) {
                                { return jd(0.0); }
                            }
                            l_target: i64 = jr_own(jgetf_gdObject(jm_get_1(GDInstructionOperands__uget_other(this), 0))); defer jr_ldrop(&l_target);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(Math__s_hypot_2(jl2d(ji(jm_CenterX_0(l_target) - (jx(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody))), jl2d(ji(jm_CenterY_0(l_target) - jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("ChosenLevel"), l_method)) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jgetf_chosen(jgetf_selector(l_layer))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("ItemLevel"), l_method)) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_level_1((jx(jgetf_shop(l_layer)) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt((jx(jm_equals_1(jr_str("Money"), l_method)) or_break jbody)), jfm) {
                            { return jr_tv(jl2d(jm_money_1((jx(jgetf_shop(l_layer)) or_break jbody), (jx(jm_text_1(this, l_arg)) or_break jbody))), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("Scale::Value"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("Scale::this.gdUtil.Value"), l_method)) or_break jbody)))), jfm) {
                            { return jr_tv(jgetf_scaleX(jgetf_gdObject(l_layer)), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("Value"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("this.gdUtil.Value"), l_method)) or_break jbody)))), jfm) {
                            { return jr_tv(jm_get_1((jx(jgetf_panelControls(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("DraggableSliderControl::this.gdUtil.Value"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("DraggableSliderControl::Value"), l_method)) or_break jbody)))), jfm) {
                            { return jr_tv(jm_doubleValue_0(jm_getOrDefault_2((jx(jgetf_sliderValues(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, Double__s_valueOf_1(jd(0.0)))), jfm); }
                        }
                        if jr_tv(jt(jb(jt(jb(jt((jb(jt((jx(jm_equals_1(jr_str("PointX"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("PointY"), l_method)) or_break jbody))))) && jt((jx(jm_hasPhysics_0(GDInstructionOperands__uget_state(this))) or_break jbody)))) && jt((jx(jm_hasAnchor_2((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, (jx(GDInstructionOperands__s_path_1((jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody))) or_break jbody))) or_break jbody)))), jfm) {
                            { return jr_tv(jm_anchorValue_3((jx(jm_physics_0(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer, (jx(GDInstructionOperands__s_path_1((jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody))) or_break jbody), (jx(jm_equals_1(jr_str("PointX"), l_method)) or_break jbody)), jfm); }
                        }
                        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("PointX"), l_method)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("PointY"), l_method)) or_break jbody)))), jfm) {
                            l_horizontal: i64 = jm_equals_1(jr_str("PointX"), l_method);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_point: i64 = jr_own(GDInstructionOperands__s_path_1((jx(GDInstructionOperands__s_unquote_1(l_arg)) or_break jbody))); defer jr_ldrop(&l_point);
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            if jr_tv(jt(jb(jt((jx(jm_hasOffsetOrigin_2(GDInstructionOperands__uget_state(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_point)) or_break jbody)) && jt(jnot((jx(jm_usesLayerBounds_1((jx(jgetf_platforms(GDInstructionOperands__uget_state(this))) or_break jbody), l_layer)) or_break jbody))))), jfm) {
                                { return jr_tv(jl2d(jm_spriteWorldPoint_3(GDInstructionOperands__uget_state(this), (jx(jgetf_gdObject(l_layer)) or_break jbody), l_point, l_horizontal)), jfm); }
                            }
                            l_coordinate: i64 = jm_pointOffset_4(GDInstructionOperands__uget_state(this), l_layer, l_point, (0 if jt(l_horizontal) else 1), (GDInstructionOperands__uget_pointOffsetX(this) if jt(l_horizontal) else GDInstructionOperands__uget_pointOffsetY(this)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_scale: i64 = (jgetf_scaleX(jgetf_gdObject(l_layer)) if jt(l_horizontal) else jgetf_scaleY(jgetf_gdObject(l_layer)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            l_offset: i64 = Math__s_roundFloat_1(jd2f(jd(jf(jr_dabs(l_scale)) * jf(jd2f(jl2d(l_coordinate))))));
                            jr_tpop(jfm);
                            l_dimension: i64 = (jgetf_width(jgetf_gdObject(l_layer)) if jt(l_horizontal) else jgetf_height(jgetf_gdObject(l_layer)));
                            jr_tpop(jfm);
                            if jexc != 0 { return 0; }
                            { return jr_tv(jl2d(ji(((jm_getXP_0(l_layer) if jt(l_horizontal) else jm_getYP_0(l_layer))) + ((ji(l_dimension - l_offset) if jt(jb(jf(l_scale) < jf(jd(0.0)))) else l_offset)))), jfm); }
                        }
                        { return jr_tv(jm_expressionProperty_2(this, (jx(jgetf_gdObject(l_layer)) or_break jbody), l_method), jfm); }
                    }
                }
            }
            jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unsupported numeric expression "), l_expression)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_containsKey_1(GDInstructionOperands__uget_arguments(this), l_expression)) or_break jbody)), jfm) {
            { return jr_tv(Double__s_parseDouble_1((jx(jm_toString_0((jx(jm_get_1(GDInstructionOperands__uget_arguments(this), l_expression)) or_break jbody))) or_break jbody)), jfm); }
        }
        if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_eventNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_expression)) or_break jbody)), jfm) {
            { return jr_tv(jm_doubleValue_0(jm_get_1((jx(jgetf_eventNumbers(GDInstructionOperands__uget_state(this))) or_break jbody), l_expression)), jfm); }
        }
        l_arrayStart: i64 = String__m_indexOfChar_1(l_expression, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_arrayEnd: i64 = jm_indexOf_2(l_expression, jr_str("]."), ji(l_arrayStart + 1));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(l_arrayStart > 0)) && jt(jb(l_arrayEnd > l_arrayStart)))) && jt(jnot((jx(jm_isEmpty_0((jx(jgetf_structureStrings(GDInstructionOperands__uget_state(this))) or_break jbody))) or_break jbody))))), jfm) {
            l_arrayName: i64 = jr_own(GDInstructionOperands__s_path_1((jx(jm_substring_2(l_expression, 0, l_arrayStart)) or_break jbody))); defer jr_ldrop(&l_arrayName);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_item: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_expression, ji(l_arrayStart + 1), l_arrayEnd)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_key: i64 = jr_own(jr_concat(jr_concat(jr_concat(l_arrayName, jr_strOfChar(91)), jr_strOfLong(l_item)), jm_substring_1(l_expression, l_arrayEnd))); defer jr_ldrop(&l_key);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jm_containsKey_1((jx(jgetf_structureStrings(GDInstructionOperands__uget_state(this))) or_break jbody), l_key)) or_break jbody)), jfm) {
                l_valueText: i64 = jr_own(jm_get_1((jx(jgetf_structureStrings(GDInstructionOperands__uget_state(this))) or_break jbody), l_key)); defer jr_ldrop(&l_valueText);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                { return jr_tv((jd(0.0) if jt((jx(jm_isEmpty_0(l_valueText)) or_break jbody)) else Double__s_parseDouble_1(l_valueText)), jfm); }
            }
        }
        l_dot: i64 = String__m_indexOfChar_1(l_expression, 46);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_dot > 0)) && jt(jnot((jx(jm_startsWith_1(l_expression, jr_str("this."))) or_break jbody))))), jfm) {
            jm_collect_2(this, (jx(jm_substring_2(l_expression, 0, l_dot)) or_break jbody), GDInstructionOperands__uget_other(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDInstructionOperands__uget_other(this))) or_break jbody))), jfm) {
                l_owner: i64 = jr_own(jgetf_gdObject(jm_sourceLayer_1(this, GDInstructionOperands__uget_other(this)))); defer jr_ldrop(&l_owner);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_path: i64 = jr_own(jm_substring_1(l_expression, ji(l_dot + 1))); defer jr_ldrop(&l_path);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_bracket: i64 = String__m_indexOfChar_1(l_path, 91);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_bracket > 0)) && jt((jx(jm_endsWith_1(l_path, jr_str("]"))) or_break jbody)))), jfm) {
                    l_fieldName: i64 = jr_own(jm_substring_2(l_path, 0, l_bracket)); defer jr_ldrop(&l_fieldName);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_owner, l_fieldName)) or_break jbody))), jfm) {
                        { return jd(0.0); }
                    }
                    l_array: i64 = jr_own(jm_get_2(GDInstructionOperands__uget_variables(this), l_owner, l_fieldName)); defer jr_ldrop(&l_array);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_index: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_path, ji(l_bracket + 1), ji((jx(jm_length_0(l_path)) or_break jbody) - 1))) or_break jbody)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_array)) or_break jbody))) or_break jbody))) || jt(jb(l_index < 0)))) || jt(jb(l_index >= (jx(Array__s_getLength_1(l_array)) or_break jbody))))), jfm) {
                        { return jd(0.0); }
                    }
                    { return jr_tv(Double__s_parseDouble_1((jx(jm_toString_0((jx(Array__s_get_2(l_array, l_index)) or_break jbody))) or_break jbody)), jfm); }
                }
                { return jr_tv(jm_numericVariable_2(this, l_owner, l_path), jfm); }
            }
        }
        l_bracketStart: i64 = String__m_indexOfChar_1(l_expression, 91);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_bracketStart > 0)) && jt((jx(jm_endsWith_1(l_expression, jr_str("]"))) or_break jbody)))), jfm) {
            l_container: i64 = jr_own(jm_substring_2(l_expression, 0, l_bracketStart)); defer jr_ldrop(&l_container);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_parent: i64 = jr_own(jm_scope_1(this, l_container)); defer jr_ldrop(&l_parent);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_field: i64 = jr_own(GDInstructionOperands__s_path_1(l_container)); defer jr_ldrop(&l_field);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_has_2(GDInstructionOperands__uget_variables(this), l_parent, l_field)) or_break jbody))), jfm) {
                { return jd(0.0); }
            }
            l_values: i64 = jr_own(jm_get_2(GDInstructionOperands__uget_variables(this), l_parent, l_field)); defer jr_ldrop(&l_values);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_values)) or_break jbody))) or_break jbody))) && jt((jx(jm_contains_1((jx(jm_substring_1(l_expression, l_bracketStart)) or_break jbody), jr_str("."))) or_break jbody)))), jfm) {
                { return jr_tv(jm_numericVariable_2(this, l_parent, (jx(jm_structurePath_1(this, l_expression)) or_break jbody)), jfm); }
            }
            l_nested: i64 = jm_indexOf_2(l_expression, jr_str("]["), ji(l_bracketStart + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(l_nested > 0)) && jt(jb(jisa(jclass(l_values), jcid_JArray))))), jfm) {
                l_row: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_expression, ji(l_bracketStart + 1), l_nested)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_col: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_expression, ji(l_nested + 2), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_rows: i64 = jr_own(l_values); defer jr_ldrop(&l_rows);
                jr_tpop(jfm);
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_row < 0)) || jt(jb(l_row >= (jx(jr_alen(l_rows)) or_break jbody))))) || jt(jb(l_col < 0)))) || jt(jb(l_col >= (jx(jr_alen(jr_aget(l_rows, l_row))) or_break jbody))))), jfm) {
                    { return jd(0.0); }
                }
                { return jr_tv(Double__s_parseDouble_1((jx(jr_aget(jr_aget(l_rows, l_row), l_col)) or_break jbody)), jfm); }
            }
            l_index: i64 = jr_d2i(jm_number_1(this, (jx(jm_substring_2(l_expression, ji(l_bracketStart + 1), ji((jx(jm_length_0(l_expression)) or_break jbody) - 1))) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isArray_0((jx(Object__m_getClass_0(l_values)) or_break jbody))) or_break jbody))) || jt(jb(l_index < 0)))) || jt(jb(l_index >= (jx(Array__s_getLength_1(l_values)) or_break jbody))))), jfm) {
                { return jd(0.0); }
            }
            l_entry: i64 = jr_own(Array__s_get_2(l_values, l_index)); defer jr_ldrop(&l_entry);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(l_entry == 0)), jfm) {
                { return jd(0.0); }
            }
            if jr_tv(jt(jb(jisa(jclass(l_entry), jcid_Number))), jfm) {
                { return jr_tv(jm_doubleValue_0((l_entry)), jfm); }
            }
            { return jr_tv(Double__s_parseDouble_1((jx(jm_toString_0(l_entry)) or_break jbody)), jfm); }
        }
        { return jr_tv(jm_numericVariable_2(this, (jx(jm_scope_1(this, l_expression)) or_break jbody), (jx(GDInstructionOperands__s_path_1(l_expression)) or_break jbody)), jfm); }
    }
    return 0;
}

// jclass PositionFilter extends Object
// jfield PositionFilter target horizontal op threshold inverted
// jref PositionFilter target op threshold
// jouter PositionFilter GDInstructionOperands
PositionFilter__sinit: i64 = 0;
PositionFilter__clinit :: proc() -> i64 {
    if PositionFilter__sinit != 0 { return jr_classInitAgain(PositionFilter__sinit, "org.allbinary.game.canvas.GDInstructionOperands$PositionFilter"); }
    PositionFilter__sinit = 1;
    Object__clinit();
    if jexc != 0 { PositionFilter__sinit = 2; }
    return 0;
}
PositionFilter__initFields :: proc(this: i64) -> i64 {
    return 0;
}
PositionFilter__init_5 :: proc(this: i64, p_target: i64, p_horizontal: i64, p_op: i64, p_threshold: i64, p_inverted: i64) -> i64 {
    l_target: i64 = p_target;
    l_horizontal: i64 = p_horizontal;
    l_op: i64 = p_op;
    l_threshold: i64 = p_threshold;
    l_inverted: i64 = p_inverted;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    PositionFilter__initFields(this);
    jfm := jr_enter();
            PositionFilter__uset_target(this, l_target);
            jr_tpop(jfm);
            PositionFilter__uset_horizontal(this, l_horizontal);
            jr_tpop(jfm);
            PositionFilter__uset_op(this, l_op);
            jr_tpop(jfm);
            PositionFilter__uset_threshold(this, l_threshold);
            jr_tpop(jfm);
            PositionFilter__uset_inverted(this, l_inverted);
            jr_tpop(jfm);
    return 0;
}
PositionFilter__new_5 :: proc(p_target: i64, p_horizontal: i64, p_op: i64, p_threshold: i64, p_inverted: i64) -> i64 {
    if PositionFilter__sinit != 1 { PositionFilter__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_PositionFilter, jsize_PositionFilter);
    PositionFilter__init_5(this, p_target, p_horizontal, p_op, p_threshold, p_inverted);
    if jexc != 0 { return 0; }
    return this;
}

