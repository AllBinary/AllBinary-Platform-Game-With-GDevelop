// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDAbsorbus extends Object
GDAbsorbus__sinit: i64 = 0;
GDAbsorbus__sv_REFERENCE_DIAMETER: i64 = 0;
GDAbsorbus__sget_REFERENCE_DIAMETER :: proc() -> i64 { return jd(124.0); }
GDAbsorbus__sset_REFERENCE_DIAMETER :: proc(v: i64) -> i64 { if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } } GDAbsorbus__sv_REFERENCE_DIAMETER = v; return v; }
GDAbsorbus__clinit :: proc() -> i64 {
    if GDAbsorbus__sinit != 0 { return jr_classInitAgain(GDAbsorbus__sinit, "org.allbinary.game.canvas.GDAbsorbus"); }
    GDAbsorbus__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    GDAbsorbus__sv_REFERENCE_DIAMETER = jd(124.0);
    jr_tpop(jfm);
    if jexc != 0 { GDAbsorbus__sinit = 2; }
    return 0;
}
GDAbsorbus__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDAbsorbus__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDAbsorbus__initFields(this);
    return 0;
}
GDAbsorbus__new_0 :: proc() -> i64 {
    if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDAbsorbus, jsize_GDAbsorbus);
    GDAbsorbus__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDAbsorbus__s_selected_4 :: proc(p_candidates: i64, p_picked: i64, p_slot: i64, p_newest: i64) -> i64 {
    if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } }
    l_candidates: i64 = p_candidates;
    l_picked: i64 = p_picked;
    l_slot: i64 = p_slot;
    l_newest: i64 = p_newest;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_slot >= 0)) && jt(jb(l_slot < (jx(jr_alen(l_picked)) or_break jbody))))) && jt((jx(jm_contains_1(l_candidates, (jx(jr_aget(l_picked, l_slot)) or_break jbody))) or_break jbody)))), jfm) {
            { return jr_ret(jr_aget(l_picked, l_slot), jfm); }
        }
        if true {
            jiterable_1 := jr_own(l_picked); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_candidate: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_candidate); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt(jb(jt(jb(l_candidate != 0)) && jt((jx(jm_contains_1(l_candidates, l_candidate)) or_break jbody)))), jfm) {
                { return jr_ret(l_candidate, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_ret(jm_get_1(l_candidates, (ji((jx(jm_size_0(l_candidates)) or_break jbody) - 1) if jt(l_newest) else 0)), jfm); }
    }
    return 0;
}
GDAbsorbus__s_execute_5 :: proc(p_data: i64, p_action: i64, p_picked: i64, p_sourceSlot: i64, p_targetSlot: i64) -> i64 {
    if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } }
    l_data: i64 = p_data;
    l_action: i64 = p_action;
    l_picked: i64 = p_picked;
    l_sourceSlot: i64 = p_sourceSlot;
    l_targetSlot: i64 = p_targetSlot;
    jfm := jr_enter();
    jbody: {
        l_place: i64 = jm_equals_1(l_action, jr_str("Absorbus::PlaceImage"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_remove: i64 = jm_equals_1(l_action, jr_str("Absorbus::RemoveWithImage"));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sources: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_sources);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_targets: i64 = jr_own(ArrayList__new_0()); defer jr_ldrop(&l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, (jx(jm_p_1(l_data, 1)) or_break jbody), l_sources);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_collect_2(l_data, (jx(jm_p_1(l_data, (2 if jt(jb(jt(l_place) || jt(l_remove))) else 3))) or_break jbody), l_targets);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isEmpty_0(l_sources)) or_break jbody)) || jt((jx(jm_isEmpty_0(l_targets)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_first: i64 = jr_own(GDAbsorbus__s_selected_4(l_sources, l_picked, l_sourceSlot, l_place)); defer jr_ldrop(&l_first);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_isDestroyed_0(l_first)) or_break jbody)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(l_remove), jfm) {
            l_attached: i64 = 0;
            if true {
                jiterable_2 := jr_own(l_targets); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
                jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                    l_image: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_image); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jnot((jx(jm_isDestroyed_0(l_image)) or_break jbody))) && jt((jx(jm_attached_2((jx(jgetf_state(l_data)) or_break jbody), l_image, l_first)) or_break jbody)))), jfm) {
                    jm_setDestroyed_1(l_image, 1);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_attached = 1;
                    jr_tpop(jfm);
                }
                }
            }
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_attached), jfm) {
                jm_setDestroyed_1(l_first, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_tv(l_attached, jfm); }
        }
        l_second: i64 = jr_own(GDAbsorbus__s_selected_4(l_targets, l_picked, l_targetSlot, l_place)); defer jr_ldrop(&l_second);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(l_second == l_first)) || jt((jx(jm_isDestroyed_0(l_second)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(l_place), jfm) {
            l_scale: i64 = jd2f(jd(jf(jd2f(jl2d(jgetf_width(jgetf_gdObject(l_first))))) / jf(GDAbsorbus__sget_REFERENCE_DIAMETER())));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleX((jx(jgetf_gdObject(l_second)) or_break jbody), l_scale);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleY((jx(jgetf_gdObject(l_second)) or_break jbody), l_scale);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setScalable_0(l_second);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDAbsorbus__s_center_3(l_second, jm_CenterX_0((jx(jgetf_gdObject(l_first)) or_break jbody)), (jx(jm_CenterY_0((jx(jgetf_gdObject(l_first)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 1; }
        }
        l_physics: i64 = jr_own(jm_physics_0((jx(jgetf_state(l_data)) or_break jbody))); defer jr_ldrop(&l_physics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jm_ready_0(l_physics)) or_break jbody))), jfm) {
            { return 0; }
        }
        l_dx: i64 = jl2d(ji(jm_CenterX_0((jx(jgetf_gdObject(l_second)) or_break jbody)) - jm_CenterX_0((jx(jgetf_gdObject(l_first)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_dy: i64 = jl2d(ji(jm_CenterY_0((jx(jgetf_gdObject(l_second)) or_break jbody)) - jm_CenterY_0((jx(jgetf_gdObject(l_first)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_vx: i64 = jm_velocity_2(l_physics, l_first, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_vy: i64 = jm_velocity_2(l_physics, l_first, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_otherX: i64 = jm_velocity_2(l_physics, l_second, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_otherY: i64 = jm_velocity_2(l_physics, l_second, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(l_action, jr_str("Absorbus::AreGoingNearer"))) or_break jbody)), jfm) {
            { return jr_tv(jb(jf(jd(jf(jd(jf(l_dx) * jf((jd(jf(l_vx) - jf(l_otherX)))))) + jf(jd(jf(l_dy) * jf((jd(jf(l_vy) - jf(l_otherY)))))))) > jf(jd(0.0))), jfm); }
        }
        l_diameter: i64 = jl2d(jgetf_width(jgetf_gdObject(l_first)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_other: i64 = jl2d(jgetf_width(jgetf_gdObject(l_second)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_reduced: i64 = jr_dmax(jd(0.0), jd(jf(jd(jf(jd(2.0)) * jf(Math__s_hypot_2(l_dx, l_dy)))) - jf(l_diameter)));
        jr_tpop(jfm);
        if jr_tv(jt(jb(jt(jb(jf(l_reduced) >= jf(l_other))) || jt(jb(jf(l_diameter) <= jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_original: i64 = jd(jf(l_diameter) * jf(l_diameter));
        jr_tpop(jfm);
        l_transferred: i64 = jd(jf(jd(jf(l_other) * jf(l_other))) - jf(jd(jf(l_reduced) * jf(l_reduced))));
        jr_tpop(jfm);
        l_total: i64 = jd(jf(l_original) + jf(l_transferred));
        jr_tpop(jfm);
        GDAbsorbus__s_resize_3(l_physics, l_first, ji(Math__s_round_1(Math__s_sqrt_1(l_total))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDAbsorbus__s_resize_3(l_physics, l_second, ji(Math__s_round_1(l_reduced)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_velocity_3(l_physics, l_first, jd(jf((jd(jf(jd(jf(l_vx) * jf(l_original))) + jf(jd(jf(l_otherX) * jf(l_transferred)))))) / jf(l_total)), jd(jf((jd(jf(jd(jf(l_vy) * jf(l_original))) + jf(jd(jf(l_otherY) * jf(l_transferred)))))) / jf(l_total)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDAbsorbus__s_center_3 :: proc(p_layer: i64, p_x: i64, p_y: i64) -> i64 {
    if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } }
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        jm_setPosition_3(l_layer, ji(ji(jm_getXP_0(l_layer) + l_x) - (jx(jm_CenterX_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody)), ji(ji(jm_getYP_0(l_layer) + l_y) - (jx(jm_CenterY_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody)), (jx(jm_getZP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_layer, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDAbsorbus__s_resize_3 :: proc(p_physics: i64, p_layer: i64, p_size: i64) -> i64 {
    if GDAbsorbus__sinit != 1 { GDAbsorbus__clinit(); if jexc != 0 { return 0; } }
    l_physics: i64 = p_physics;
    l_layer: i64 = p_layer;
    l_size: i64 = p_size;
    jfm := jr_enter();
    jbody: {
        l_anyType: i64 = jr_own(jgetf_gdObject(l_layer)); defer jr_ldrop(&l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_x: i64 = jm_CenterX_0(l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = jm_CenterY_0(l_anyType);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_scaleX(l_anyType, jd2f(jd(jf(jgetf_scaleX(l_anyType)) * jf(jd2f(jd(jf(jd2f(jl2d(l_size))) / jf(jd2f(jl2d(jr_lmax(1, (jx(jgetf_width(l_anyType)) or_break jbody)))))))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_scaleY(l_anyType, jd2f(jd(jf(jgetf_scaleY(l_anyType)) * jf(jd2f(jd(jf(jd2f(jl2d(l_size))) / jf(jd2f(jl2d(jr_lmax(1, (jx(jgetf_height(l_anyType)) or_break jbody)))))))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_2(l_anyType, l_size, l_size);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateSize_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setScalable_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDAbsorbus__s_center_3(l_layer, l_x, l_y);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_resizeCircle_2(l_physics, l_layer, l_size);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

