// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.HashSet
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDPositionTweens extends Object
// jfield GDPositionTweens lockObject active sceneTransitions cameraTransitions completed
// jref GDPositionTweens lockObject active sceneTransitions cameraTransitions completed
// jprivate GDPositionTweens complete_1
// jprivate GDPositionTweens schedule_1
GDPositionTweens__sinit: i64 = 0;
GDPositionTweens__clinit :: proc() -> i64 {
    if GDPositionTweens__sinit != 0 { return jr_classInitAgain(GDPositionTweens__sinit, "org.allbinary.game.canvas.GDPositionTweens"); }
    GDPositionTweens__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDPositionTweens__sinit = 2; }
    return 0;
}
GDPositionTweens__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPositionTweens__uset_lockObject(this, Any__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPositionTweens__uset_active(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPositionTweens__uset_sceneTransitions(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPositionTweens__uset_cameraTransitions(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPositionTweens__uset_completed(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPositionTweens__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPositionTweens__initFields(this);
}
GDPositionTweens__new_0 :: proc() -> i64 {
    if GDPositionTweens__sinit != 1 { GDPositionTweens__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPositionTweens, jsize_GDPositionTweens);
    GDPositionTweens__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPositionTweens__s_eased_2 :: proc(p_t: i64, p_easing: i64) -> i64 {
    if GDPositionTweens__sinit != 1 { GDPositionTweens__clinit(); if jexc != 0 { return 0; } }
    l_t: i64 = p_t;
    l_easing: i64 = p_easing;
    jfm := jr_enter();
    jbody: {
        l_progress: i64 = 0;
        if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("swingFrom"), l_easing)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("easeInBack"), l_easing)) or_break jbody)))), jfm) {
            l_progress = jd(jf(jd(jf(l_t) * jf(l_t))) * jf((jd(jf(jd(jf(jd(2.70158)) * jf(l_t))) - jf(jd(1.70158))))));
            jr_tpop(jfm);
        } else if jr_tv(jt(jb(jt((jx(jm_equals_1(jr_str("swingTo"), l_easing)) or_break jbody)) || jt((jx(jm_equals_1(jr_str("easeOutBack"), l_easing)) or_break jbody)))), jfm) {
            l_u: i64 = jd(jf(l_t) - jf(jd(1.0)));
            jr_tpop(jfm);
            l_progress = jd(jf(jd(jf(jd(jf(l_u) * jf(l_u))) * jf((jd(jf(jd(jf(jd(2.70158)) * jf(l_u))) + jf(jd(1.70158))))))) + jf(jd(1.0)));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("bouncePast"), l_easing)) or_break jbody)), jfm) {
            l_center: i64 = (jd(0.0) if jt(jb(jf(l_t) < jf(jd(jf(jd(1.0)) / jf(jd(2.75)))))) else (jd(1.5) if jt(jb(jf(l_t) < jf(jd(jf(jd(2.0)) / jf(jd(2.75)))))) else (jd(2.25) if jt(jb(jf(l_t) < jf(jd(jf(jd(2.5)) / jf(jd(2.75)))))) else jd(2.625))));
            jr_tpop(jfm);
            l_distance: i64 = jd(jf(jd(jf(jd(2.75)) * jf(l_t))) - jf(l_center));
            jr_tpop(jfm);
            l_progress = (jd(jf(l_distance) * jf(l_distance)) if jt(jb(jf(l_center) == jf(jd(0.0)))) else jd(jf(((jd(1.25) if jt(jb(jf(l_center) == jf(jd(1.5)))) else (jd(1.0625) if jt(jb(jf(l_center) == jf(jd(2.25)))) else jd(1.015625))))) - jf(jd(jf(l_distance) * jf(l_distance)))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutQuad"), l_easing)) or_break jbody)), jfm) {
            l_progress = jd(jf(l_t) * jf((jd(jf(jd(2.0)) - jf(l_t)))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutQuad"), l_easing)) or_break jbody)), jfm) {
            l_progress = (jd(jf(jd(jf(jd(2.0)) * jf(l_t))) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(jd(2.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t))))))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutCubic"), l_easing)) or_break jbody)), jfm) {
            l_progress = (jd(jf(jd(jf(jd(jf(jd(4.0)) * jf(l_t))) * jf(l_t))) * jf(l_t)) if jt(jb(jf(l_t) < jf(jd(0.5)))) else jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(jd(jf(jd(4.0)) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t)))))) * jf((jd(jf(jd(1.0)) - jf(l_t))))))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeInOutSine"), l_easing)) or_break jbody)), jfm) {
            l_progress = jd(jf((jd(jf(jd(1.0)) - jf(Math__s_cos_1(jd(jf(l_t) * jf(Math__sget_PI()))))))) / jf(jd(2.0)));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutSine"), l_easing)) or_break jbody)), jfm) {
            l_progress = Math__s_sin_1(jd(jf(jd(jf(l_t) * jf(Math__sget_PI()))) / jf(jd(2.0))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutExpo"), l_easing)) or_break jbody)), jfm) {
            l_progress = (jd(1.0) if jt(jb(jf(l_t) >= jf(jd(1.0)))) else jd(jf(jd(1.0)) - jf(Math__s_pow_2(jd(2.0), jd(jf(jl2d((-10))) * jf(l_t))))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeOutCubic"), l_easing)) or_break jbody)), jfm) {
            l_inverse: i64 = jd(jf(jd(1.0)) - jf(l_t));
            jr_tpop(jfm);
            l_progress = jd(jf(jd(1.0)) - jf(jd(jf(jd(jf(l_inverse) * jf(l_inverse))) * jf(l_inverse))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeInCirc"), l_easing)) or_break jbody)), jfm) {
            l_progress = jd(jf(jd(1.0)) - jf(Math__s_sqrt_1(jr_dmax(jd(0.0), jd(jf(jd(1.0)) - jf(jd(jf(l_t) * jf(l_t))))))));
            jr_tpop(jfm);
        } else if jr_tv(jt((jx(jm_equals_1(jr_str("easeInCubic"), l_easing)) or_break jbody)), jfm) {
            l_progress = jd(jf(jd(jf(l_t) * jf(l_t))) * jf(l_t));
            jr_tpop(jfm);
        } else {
            l_progress = l_t;
            jr_tpop(jfm);
        }
        { return jr_tv(l_progress, jfm); }
    }
    return 0;
}
GDPositionTweens__m_startCamera_7 :: proc(this: i64, p_state: i64, p_name: i64, p_layer: i64, p_x: i64, p_y: i64, p_easing: i64, p_duration: i64) -> i64 {
    l_state: i64 = p_state;
    l_name: i64 = p_name;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_easing: i64 = p_easing;
    l_duration: i64 = p_duration;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                l_i: i64 = ji(jm_size_0(GDPositionTweens__uget_cameraTransitions(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_i = ji(l_i - 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_i >= 0)), jfm) { break; }
                l_prior: i64 = jr_own(jm_get_1(GDPositionTweens__uget_cameraTransitions(this), l_i)); defer jr_ldrop(&l_prior);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jx(jm_equals_1((jx(jgetf_name(l_prior)) or_break jbody), l_name)) or_break jbody)) || jt((jx(jm_equals_1((jx(jgetf_layer(l_prior)) or_break jbody), l_layer)) or_break jbody)))), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_cameraTransitions(this), l_i);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            l_camera: i64 = jr_own(CameraTransition__new_7(l_state, l_name, l_layer, l_x, l_y, l_easing, l_duration)); defer jr_ldrop(&l_camera);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_update_1(l_camera, (jx(jgetf_start(l_camera)) or_break jbody))) or_break jbody))), jfm) {
                jm_add_1(GDPositionTweens__uget_cameraTransitions(this), l_camera);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPositionTweens__m_startSceneVariable_8 :: proc(this: i64, p_scene: i64, p_variables: i64, p_name: i64, p_path: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_variables: i64 = p_variables;
    l_name: i64 = p_name;
    l_path: i64 = p_path;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_start: i64 = p_start;
    l_duration: i64 = p_duration;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_sceneTransitions(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                if jr_tv(jt((jx(jm_equals_1((jx(jgetf_name(jm_get_1(GDPositionTweens__uget_sceneTransitions(this), l_index))) or_break jbody), l_name)) or_break jbody)), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_sceneTransitions(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            l_transition: i64 = jr_own(SceneTransition__new_8(l_scene, l_variables, l_name, l_path, l_target, l_easing, l_start, l_duration)); defer jr_ldrop(&l_transition);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_update_1(l_transition, l_start)) or_break jbody))), jfm) {
                jm_add_1(GDPositionTweens__uget_sceneTransitions(this), l_transition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPositionTweens__m_startVariable_9 :: proc(this: i64, p_layer: i64, p_name: i64, p_path: i64, p_variables: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_path: i64 = p_path;
    l_variables: i64 = p_variables;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_start: i64 = p_start;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        jm_schedule_1(this, (jx(VariableTransition__new_9(l_layer, l_name, l_path, l_variables, l_target, l_easing, l_start, l_duration, l_destroy)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_stop_3 :: proc(this: i64, p_layer: i64, p_name: i64, p_finish: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_finish: i64 = p_finish;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_active(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                l_item: i64 = jr_own(jm_get_1(GDPositionTweens__uget_active(this), l_index)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb((jx(jgetf_layer(l_item)) or_break jbody) == l_layer)) && jt((jx(jm_equals_1((jx(jgetf_name(l_item)) or_break jbody), l_name)) or_break jbody)))), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_active(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(l_finish) && jt((jx(jm_update_1(l_item, jladd(jgetf_start(l_item), (jx(jgetf_duration(l_item)) or_break jbody)))) or_break jbody)))), jfm) {
                        jm_complete_1(this, l_item);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                }
                }
            }
        }
    }
    return 0;
}
GDPositionTweens__m_clear_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            jm_clear_0(GDPositionTweens__uget_active(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clear_0(GDPositionTweens__uget_sceneTransitions(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clear_0(GDPositionTweens__uget_cameraTransitions(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_clear_0(GDPositionTweens__uget_completed(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDPositionTweens__m_finished_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            { return jr_tv(jb(jt(jm_containsKey_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) && jt(jm_contains_1((jx(jm_get_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody), l_name))), jfm); }
        }
    }
    return 0;
}
GDPositionTweens__m_complete_1 :: proc(this: i64, p_transition: i64) -> i64 {
    l_transition: i64 = p_transition;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jgetf_gdObject(jgetf_layer(l_transition)) != (jx(jgetf_owner(l_transition)) or_break jbody))) || jt((jx(jm_isDestroyed_0((jx(jgetf_layer(l_transition)) or_break jbody))) or_break jbody)))), jfm) {
            jm_remove_1(GDPositionTweens__uget_completed(this), (jx(jgetf_owner(l_transition)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(jgetf_layer(l_transition))) or_break jbody))) or_break jbody))), jfm) {
            jm_put_2(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(jgetf_layer(l_transition))) or_break jbody), (jx(HashSet__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jm_add_1(jm_get_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(jgetf_layer(l_transition))) or_break jbody)), (jx(jgetf_name(l_transition)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_progress_3 :: proc(this: i64, p_layer: i64, p_name: i64, p_now: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                jiterable_4 := jr_own(GDPositionTweens__uget_active(this)); defer jr_ldrop(&jiterable_4); jr_tpop(jfm);
                jiterator_4 := jr_own(jm_iterator_0(jiterable_4)); defer jr_ldrop(&jiterator_4); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_4), jfm) != 0 {
                    l_item: i64 = jr_own(jm_next_0(jiterator_4)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(jt(jb((jx(jgetf_layer(l_item)) or_break jbody) == l_layer)) && jt(jb(jgetf_owner(l_item) == (jx(jgetf_gdObject(l_layer)) or_break jbody))))) && jt((jx(jm_equals_1((jx(jgetf_name(l_item)) or_break jbody), l_name)) or_break jbody)))), jfm) {
                    { return jr_tv(jm_progress_1(l_item, l_now), jfm); }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return jr_tv((jd(1.0) if jt(jm_finished_2(this, l_layer, l_name)) else jd(0.0)), jfm); }
        }
    }
    return 0;
}
GDPositionTweens__m_playing_2 :: proc(this: i64, p_layer: i64, p_name: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                jiterable_5 := jr_own(GDPositionTweens__uget_active(this)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
                jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
                for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                    l_item: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_item); jr_tpop(jfm);
                    if jexc != 0 { break; }
                if jr_tv(jt(jb(jt(jb(jt(jb((jx(jgetf_layer(l_item)) or_break jbody) == l_layer)) && jt(jb(jgetf_owner(l_item) == (jx(jgetf_gdObject(l_layer)) or_break jbody))))) && jt((jx(jm_equals_1((jx(jgetf_name(l_item)) or_break jbody), l_name)) or_break jbody)))), jfm) {
                    { return 1; }
                }
                }
            }
            if jexc != 0 { return 0; }
            { return 0; }
        }
    }
    return 0;
}
GDPositionTweens__m_start_8 :: proc(this: i64, p_layer: i64, p_name: i64, p_horizontal: i64, p_target: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_horizontal: i64 = p_horizontal;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        jm_schedule_1(this, (jx(Transition__new_8(l_layer, l_name, l_horizontal, l_target, l_easing, l_now, l_duration, l_destroy)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_startSize_8 :: proc(this: i64, p_layer: i64, p_name: i64, p_width: i64, p_target: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_width: i64 = p_width;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        l_item: i64 = jr_own(Transition__new_8(l_layer, l_name, l_width, l_target, l_easing, l_now, l_duration, l_destroy)); defer jr_ldrop(&l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_resizing(l_item, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_initialSize(l_item, ((jx(jgetf_width(jgetf_gdObject(l_layer))) or_break jbody) if jt(l_width) else (jx(jgetf_height(jgetf_gdObject(l_layer))) or_break jbody)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_distance(l_item, jd(jf(l_target) - jf((jx(jl2d(jgetf_initialSize(l_item))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_schedule_1(this, l_item);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_startOpacity_7 :: proc(this: i64, p_layer: i64, p_name: i64, p_target: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        l_transition: i64 = jr_own(Transition__new_8(l_layer, l_name, 1, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody), l_easing, l_now, l_duration, l_destroy)); defer jr_ldrop(&l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_alpha(l_transition, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_initialOpacity(l_transition, (jx(jgetf_opacity(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_distance(l_transition, jd(jf(jr_dmax(jd(0.0), jr_dmin(jd(255.0), l_target))) - jf((jx(jgetf_initialOpacity(l_transition)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_schedule_1(this, l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_startScale_8 :: proc(this: i64, p_layer: i64, p_name: i64, p_x: i64, p_y: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        l_transition: i64 = jr_own(Transition__new_8(l_layer, l_name, 1, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody), l_easing, l_now, l_duration, l_destroy)); defer jr_ldrop(&l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_scaling(l_transition, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_initialScaleX(l_transition, (jx(jgetf_scaleX(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_initialScaleY(l_transition, (jx(jgetf_scaleY(jgetf_gdObject(l_layer))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_distance(l_transition, jd(jf(l_x) - jf((jx(jgetf_initialScaleX(l_transition)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_otherDistance(l_transition, jd(jf(l_y) - jf((jx(jgetf_initialScaleY(l_transition)) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setScalable_0(l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_schedule_1(this, l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_startAngle_7 :: proc(this: i64, p_layer: i64, p_name: i64, p_target: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        l_transition: i64 = jr_own(Transition__new_8(l_layer, l_name, 1, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody), l_easing, l_now, l_duration, l_destroy)); defer jr_ldrop(&l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_angular(l_transition, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_initialAngle(l_transition, (jx(jm_Angle_0((jx(jgetf_gdObject(l_layer)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_distance(l_transition, jd(jf(l_target) - jf((jx(jl2d(jgetf_initialAngle(l_transition))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_schedule_1(this, l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_startPosition_8 :: proc(this: i64, p_layer: i64, p_name: i64, p_x: i64, p_y: i64, p_easing: i64, p_now: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_easing: i64 = p_easing;
    l_now: i64 = p_now;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
        l_transition: i64 = jr_own(Transition__new_8(l_layer, l_name, 1, l_x, l_easing, l_now, l_duration, l_destroy)); defer jr_ldrop(&l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_otherDistance(l_transition, jd(jf(l_y) - jf((jx(jl2d(jm_getYP_0(l_layer))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_schedule_1(this, l_transition);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPositionTweens__m_schedule_1 :: proc(this: i64, p_next: i64) -> i64 {
    l_next: i64 = p_next;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_active(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                l_item: i64 = jr_own(jm_get_1(GDPositionTweens__uget_active(this), l_index)); defer jr_ldrop(&l_item);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jgetf_layer(l_item) == (jx(jgetf_layer(l_next)) or_break jbody))) && jt((jx(jm_equals_1(jgetf_name(l_item), (jx(jgetf_name(l_next)) or_break jbody))) or_break jbody)))), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_active(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if jr_tv(jt((jx(jm_containsKey_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(jgetf_layer(l_next))) or_break jbody))) or_break jbody)), jfm) {
                jm_remove_1(jm_get_1(GDPositionTweens__uget_completed(this), (jx(jgetf_gdObject(jgetf_layer(l_next))) or_break jbody)), (jx(jgetf_name(l_next)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jm_update_1(l_next, (jx(jgetf_start(l_next)) or_break jbody))) or_break jbody)), jfm) {
                jm_complete_1(this, l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else {
                jm_add_1(GDPositionTweens__uget_active(this), l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPositionTweens__m_update_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
        if true {
            jlock: i64 = jr_own(GDPositionTweens__uget_lockObject(this)); defer jr_ldrop(&jlock); jr_tpop(jfm);
            if jlock == 0 { jr_npe(); return 0; }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_cameraTransitions(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_7 := true;
                for {
                    if !jfirst_7 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_7 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                if jr_tv(jt((jx(jm_update_1((jx(jm_get_1(GDPositionTweens__uget_cameraTransitions(this), l_index)) or_break jbody), l_now)) or_break jbody)), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_cameraTransitions(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_sceneTransitions(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_8 := true;
                for {
                    if !jfirst_8 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_8 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                if jr_tv(jt((jx(jm_update_1((jx(jm_get_1(GDPositionTweens__uget_sceneTransitions(this), l_index)) or_break jbody), l_now)) or_break jbody)), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_sceneTransitions(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
            if true {
                l_index: i64 = ji(jm_size_0(GDPositionTweens__uget_active(this)) - 1); jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jfirst_9 := true;
                for {
                    if !jfirst_9 {
                        l_index = ji(l_index - 1); jr_tpop(jfm);
                    }
                    jfirst_9 = false;
                    if !jr_tv(jt(jb(l_index >= 0)), jfm) { break; }
                l_transition: i64 = jr_own(jm_get_1(GDPositionTweens__uget_active(this), l_index)); defer jr_ldrop(&l_transition);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_update_1(l_transition, l_now)) or_break jbody)), jfm) {
                    jm_removeAt_1(GDPositionTweens__uget_active(this), l_index);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jm_complete_1(this, l_transition);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                }
            }
        }
    }
    return 0;
}

// jclass CameraTransition extends Object
// jfield CameraTransition state name layer easing fromX fromY toX toY start duration
// jref CameraTransition state name layer easing
// jouter CameraTransition GDPositionTweens
CameraTransition__sinit: i64 = 0;
CameraTransition__clinit :: proc() -> i64 {
    if CameraTransition__sinit != 0 { return jr_classInitAgain(CameraTransition__sinit, "org.allbinary.game.canvas.GDPositionTweens$CameraTransition"); }
    CameraTransition__sinit = 1;
    Object__clinit();
    if jexc != 0 { CameraTransition__sinit = 2; }
    return 0;
}
CameraTransition__initFields :: proc(this: i64) -> i64 {
    return 0;
}
CameraTransition__init_7 :: proc(this: i64, p_state: i64, p_name: i64, p_layer: i64, p_x: i64, p_y: i64, p_easing: i64, p_duration: i64) -> i64 {
    l_state: i64 = p_state;
    l_name: i64 = p_name;
    l_layer: i64 = p_layer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_easing: i64 = p_easing;
    l_duration: i64 = p_duration;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    CameraTransition__initFields(this);
    jfm := jr_enter();
    jbody: {
            CameraTransition__uset_state(this, l_state);
            jr_tpop(jfm);
            CameraTransition__uset_name(this, l_name);
            jr_tpop(jfm);
            CameraTransition__uset_layer(this, l_layer);
            jr_tpop(jfm);
            CameraTransition__uset_easing(this, l_easing);
            jr_tpop(jfm);
            CameraTransition__uset_fromX(this, (jx(jm_cameraLeft_1(l_state, l_layer)) or_break jbody));
            jr_tpop(jfm);
            CameraTransition__uset_fromY(this, (jx(jm_cameraTop_1(l_state, l_layer)) or_break jbody));
            jr_tpop(jfm);
            CameraTransition__uset_toX(this, l_x);
            jr_tpop(jfm);
            CameraTransition__uset_toY(this, l_y);
            jr_tpop(jfm);
            CameraTransition__uset_start(this, (jx(jm_sceneTime_0(l_state)) or_break jbody));
            jr_tpop(jfm);
            CameraTransition__uset_duration(this, l_duration);
            jr_tpop(jfm);
    }
    return 0;
}
CameraTransition__new_7 :: proc(p_state: i64, p_name: i64, p_layer: i64, p_x: i64, p_y: i64, p_easing: i64, p_duration: i64) -> i64 {
    if CameraTransition__sinit != 1 { CameraTransition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_CameraTransition, jsize_CameraTransition);
    CameraTransition__init_7(this, p_state, p_name, p_layer, p_x, p_y, p_easing, p_duration);
    if jexc != 0 { return 0; }
    return this;
}
CameraTransition__m_update_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            l_t: i64 = (jd(1.0) if jt(jb(CameraTransition__uget_duration(this) <= 0)) else jr_dmax(jd(0.0), jr_dmin(jd(1.0), jd(jf(jl2d((jlsub(l_now, CameraTransition__uget_start(this))))) / jf(jl2d(CameraTransition__uget_duration(this)))))));
            jr_tpop(jfm);
            l_progress: i64 = (jd(1.0) if jt(jb(jf(l_t) >= jf(jd(1.0)))) else GDPositionTweens__s_eased_2(l_t, CameraTransition__uget_easing(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_centerWorldView_3(CameraTransition__uget_state(this), CameraTransition__uget_layer(this), ji(Math__s_round_1(jd(jf(jl2d(CameraTransition__uget_fromX(this))) + jf(jd(jf((jd(jf(CameraTransition__uget_toX(this)) - jf(jl2d(CameraTransition__uget_fromX(this)))))) * jf(l_progress)))))), ji(Math__s_round_1(jd(jf(jl2d(CameraTransition__uget_fromY(this))) + jf(jd(jf((jd(jf(CameraTransition__uget_toY(this)) - jf(jl2d(CameraTransition__uget_fromY(this)))))) * jf(l_progress)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jf(l_t) >= jf(jd(1.0))), jfm); }
    return 0;
}

// jclass SceneTransition extends Object
// jfield SceneTransition scene variables name path easing initial target start duration
// jref SceneTransition scene variables name path easing
// jouter SceneTransition GDPositionTweens
SceneTransition__sinit: i64 = 0;
SceneTransition__clinit :: proc() -> i64 {
    if SceneTransition__sinit != 0 { return jr_classInitAgain(SceneTransition__sinit, "org.allbinary.game.canvas.GDPositionTweens$SceneTransition"); }
    SceneTransition__sinit = 1;
    Object__clinit();
    if jexc != 0 { SceneTransition__sinit = 2; }
    return 0;
}
SceneTransition__initFields :: proc(this: i64) -> i64 {
    return 0;
}
SceneTransition__init_8 :: proc(this: i64, p_scene: i64, p_variables: i64, p_name: i64, p_path: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64) -> i64 {
    l_scene: i64 = p_scene;
    l_variables: i64 = p_variables;
    l_name: i64 = p_name;
    l_path: i64 = p_path;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_start: i64 = p_start;
    l_duration: i64 = p_duration;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    SceneTransition__initFields(this);
    jfm := jr_enter();
    jbody: {
            SceneTransition__uset_scene(this, l_scene);
            jr_tpop(jfm);
            SceneTransition__uset_variables(this, l_variables);
            jr_tpop(jfm);
            SceneTransition__uset_name(this, l_name);
            jr_tpop(jfm);
            SceneTransition__uset_path(this, l_path);
            jr_tpop(jfm);
            SceneTransition__uset_target(this, l_target);
            jr_tpop(jfm);
            SceneTransition__uset_easing(this, l_easing);
            jr_tpop(jfm);
            SceneTransition__uset_start(this, l_start);
            jr_tpop(jfm);
            SceneTransition__uset_duration(this, l_duration);
            jr_tpop(jfm);
            l_value: i64 = jr_own(jm_get_2(l_variables, l_scene, l_path)); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            SceneTransition__uset_initial(this, ((jx(jm_doubleValue_0((l_value))) or_break jbody) if jt(jb(jisa(jclass(l_value), jcid_Number))) else jd(0.0)));
            jr_tpop(jfm);
    }
    return 0;
}
SceneTransition__new_8 :: proc(p_scene: i64, p_variables: i64, p_name: i64, p_path: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64) -> i64 {
    if SceneTransition__sinit != 1 { SceneTransition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_SceneTransition, jsize_SceneTransition);
    SceneTransition__init_8(this, p_scene, p_variables, p_name, p_path, p_target, p_easing, p_start, p_duration);
    if jexc != 0 { return 0; }
    return this;
}
SceneTransition__m_update_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            l_t: i64 = (jd(1.0) if jt(jb(SceneTransition__uget_duration(this) <= 0)) else jr_dmin(jd(1.0), jr_dmax(jd(0.0), jd(jf(jl2d((jlsub(l_now, SceneTransition__uget_start(this))))) / jf(jl2d(SceneTransition__uget_duration(this)))))));
            jr_tpop(jfm);
            l_value: i64 = (SceneTransition__uget_target(this) if jt(jb(jf(l_t) >= jf(jd(1.0)))) else jd(jf(SceneTransition__uget_initial(this)) + jf(jd(jf((jd(jf(SceneTransition__uget_target(this)) - jf(SceneTransition__uget_initial(this))))) * jf(GDPositionTweens__s_eased_2(l_t, SceneTransition__uget_easing(this)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_set_3(SceneTransition__uget_variables(this), SceneTransition__uget_scene(this), SceneTransition__uget_path(this), Double__s_valueOf_1(l_value));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jb(jf(l_t) >= jf(jd(1.0))), jfm); }
    return 0;
}

// jclass Transition extends Object
// jfield Transition layer owner name horizontal distance angular resizing scaling initialScaleX initialScaleY initialSize alpha initialOpacity initialAngle easing start duration destroy advanced otherDistance otherAdvanced
// jref Transition layer owner name easing
// jouter Transition GDPositionTweens
Transition__sinit: i64 = 0;
Transition__clinit :: proc() -> i64 {
    if Transition__sinit != 0 { return jr_classInitAgain(Transition__sinit, "org.allbinary.game.canvas.GDPositionTweens$Transition"); }
    Transition__sinit = 1;
    Object__clinit();
    if jexc != 0 { Transition__sinit = 2; }
    return 0;
}
Transition__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Transition__init_8 :: proc(this: i64, p_layer: i64, p_name: i64, p_horizontal: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_horizontal: i64 = p_horizontal;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_start: i64 = p_start;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    Transition__initFields(this);
    jfm := jr_enter();
    jbody: {
            Transition__uset_layer(this, l_layer);
            jr_tpop(jfm);
            Transition__uset_owner(this, (jx(jgetf_gdObject(l_layer)) or_break jbody));
            jr_tpop(jfm);
            Transition__uset_name(this, l_name);
            jr_tpop(jfm);
            Transition__uset_horizontal(this, l_horizontal);
            jr_tpop(jfm);
            Transition__uset_distance(this, jd(jf(l_target) - jf(jl2d((((jx(jm_getXP_0(l_layer)) or_break jbody) if jt(l_horizontal) else (jx(jm_getYP_0(l_layer)) or_break jbody)))))));
            jr_tpop(jfm);
            Transition__uset_easing(this, l_easing);
            jr_tpop(jfm);
            Transition__uset_start(this, l_start);
            jr_tpop(jfm);
            Transition__uset_duration(this, l_duration);
            jr_tpop(jfm);
            Transition__uset_destroy(this, l_destroy);
            jr_tpop(jfm);
    }
    return 0;
}
Transition__new_8 :: proc(p_layer: i64, p_name: i64, p_horizontal: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64, p_destroy: i64) -> i64 {
    if Transition__sinit != 1 { Transition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Transition, jsize_Transition);
    Transition__init_8(this, p_layer, p_name, p_horizontal, p_target, p_easing, p_start, p_duration, p_destroy);
    if jexc != 0 { return 0; }
    return this;
}
Transition__m_progress_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
            { return jr_tv((jd(1.0) if jt(jb(Transition__uget_duration(this) <= 0)) else jr_dmax(jd(0.0), jr_dmin(jd(1.0), jd(jf(jl2d((jlsub(l_now, Transition__uget_start(this))))) / jf(jl2d(Transition__uget_duration(this))))))), jfm); }
    return 0;
}
Transition__m_update_1 :: proc(this: i64, p_now: i64) -> i64 {
    l_now: i64 = p_now;
    jfm := jr_enter();
    jbody: {
            if jr_tv(jt(jb(jt(jb((jx(jgetf_gdObject(Transition__uget_layer(this))) or_break jbody) != Transition__uget_owner(this))) || jt((jx(jm_isDestroyed_0(Transition__uget_layer(this))) or_break jbody)))), jfm) {
                { return 1; }
            }
            l_t: i64 = jm_progress_1(this, l_now);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_apply_1(this, (jx(GDPositionTweens__s_eased_2(l_t, Transition__uget_easing(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb(jf(l_t) >= jf(jd(1.0)))) && jt(Transition__uget_destroy(this)))), jfm) {
                jm_setDestroyed_1(Transition__uget_layer(this), 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return jr_tv(jb(jf(l_t) >= jf(jd(1.0))), jfm); }
    }
    return 0;
}
Transition__m_apply_1 :: proc(this: i64, p_progress: i64) -> i64 {
    l_progress: i64 = p_progress;
    jfm := jr_enter();
    jbody: {
            l_amount: i64 = ji(Math__s_round_1(jd(jf(Transition__uget_distance(this)) * jf(l_progress))));
            jr_tpop(jfm);
            l_delta: i64 = ji(l_amount - Transition__uget_advanced(this));
            jr_tpop(jfm);
            Transition__uset_advanced(this, l_amount);
            jr_tpop(jfm);
            l_otherAmount: i64 = ji(Math__s_round_1(jd(jf(Transition__uget_otherDistance(this)) * jf(l_progress))));
            jr_tpop(jfm);
            l_otherDelta: i64 = ji(l_otherAmount - Transition__uget_otherAdvanced(this));
            jr_tpop(jfm);
            Transition__uset_otherAdvanced(this, l_otherAmount);
            jr_tpop(jfm);
            if jr_tv(jt(Transition__uget_scaling(this)), jfm) {
                jsetf_scaleX(Transition__uget_owner(this), jd2f((jd(jf(Transition__uget_initialScaleX(this)) + jf(jd(jf(Transition__uget_distance(this)) * jf(l_progress)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_scaleY(Transition__uget_owner(this), jd2f((jd(jf(Transition__uget_initialScaleY(this)) + jf(jd(jf(Transition__uget_otherDistance(this)) * jf(l_progress)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(Transition__uget_layer(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(Transition__uget_resizing(this)), jfm) {
                l_dimension: i64 = jr_lmax(0, ji(Transition__uget_initialSize(this) + l_amount));
                jr_tpop(jfm);
                jm_updateSize_2((jx(jgetf_gdObject(Transition__uget_layer(this))) or_break jbody), (l_dimension if jt(Transition__uget_horizontal(this)) else (jx(jgetf_width(jgetf_gdObject(Transition__uget_layer(this)))) or_break jbody)), ((jx(jgetf_height(jgetf_gdObject(Transition__uget_layer(this)))) or_break jbody) if jt(Transition__uget_horizontal(this)) else l_dimension));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateSize_0(Transition__uget_layer(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(Transition__uget_alpha(this)), jfm) {
                jsetf_opacity((jx(jgetf_gdObject(Transition__uget_layer(this))) or_break jbody), jd2f((jd(jf(Transition__uget_initialOpacity(this)) + jf(jd(jf(Transition__uget_distance(this)) * jf(l_progress)))))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(Transition__uget_layer(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            } else if jr_tv(jt(Transition__uget_angular(this)), jfm) {
                if jr_tv(jt(jb(l_delta != 0)), jfm) {
                    jm_setAngle_2((jx(jgetf_gdObject(Transition__uget_layer(this))) or_break jbody), jr_i16((ji(Transition__uget_initialAngle(this) + l_amount))), Transition__uget_layer(this));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            } else if jr_tv(jt(jb(jt(jb(l_delta != 0)) || jt(jb(l_otherDelta != 0)))), jfm) {
                jm_setPosition_3(Transition__uget_layer(this), ji((jx(jm_getXP_0(Transition__uget_layer(this))) or_break jbody) + ((l_delta if jt(Transition__uget_horizontal(this)) else l_otherDelta))), ji((jx(jm_getYP_0(Transition__uget_layer(this))) or_break jbody) + ((l_otherDelta if jt(Transition__uget_horizontal(this)) else l_delta))), (jx(jm_getZP_0(Transition__uget_layer(this))) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateGDObject_1(Transition__uget_layer(this), 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
    }
    return 0;
}

// jclass VariableTransition extends Transition
// jfield VariableTransition variables path initial target
// jref VariableTransition variables path
// jouter VariableTransition GDPositionTweens
VariableTransition__sinit: i64 = 0;
VariableTransition__clinit :: proc() -> i64 {
    if VariableTransition__sinit != 0 { return jr_classInitAgain(VariableTransition__sinit, "org.allbinary.game.canvas.GDPositionTweens$VariableTransition"); }
    VariableTransition__sinit = 1;
    Transition__clinit();
    if jexc != 0 { VariableTransition__sinit = 2; }
    return 0;
}
VariableTransition__initFields :: proc(this: i64) -> i64 {
    return 0;
}
VariableTransition__init_9 :: proc(this: i64, p_layer: i64, p_name: i64, p_path: i64, p_variables: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64, p_destroy: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_name: i64 = p_name;
    l_path: i64 = p_path;
    l_variables: i64 = p_variables;
    l_target: i64 = p_target;
    l_easing: i64 = p_easing;
    l_start: i64 = p_start;
    l_duration: i64 = p_duration;
    l_destroy: i64 = p_destroy;
    jfm := jr_enter();
    jbody: {
            Transition__init_8(this, l_layer, l_name, 1, (jx(jl2d(jm_getXP_0(l_layer))) or_break jbody), l_easing, l_start, l_duration, l_destroy);
            if jexc != 0 { return 0; }
            VariableTransition__initFields(this);
            jr_tpop(jfm);
            VariableTransition__uset_variables(this, l_variables);
            jr_tpop(jfm);
            VariableTransition__uset_path(this, l_path);
            jr_tpop(jfm);
            VariableTransition__uset_target(this, l_target);
            jr_tpop(jfm);
            l_value: i64 = jr_own(jm_get_2(l_variables, VariableTransition__uget_owner(this), l_path)); defer jr_ldrop(&l_value);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            VariableTransition__uset_initial(this, ((jx(jm_doubleValue_0((l_value))) or_break jbody) if jt(jb(jisa(jclass(l_value), jcid_Number))) else jd(0.0)));
            jr_tpop(jfm);
    }
    return 0;
}
VariableTransition__new_9 :: proc(p_layer: i64, p_name: i64, p_path: i64, p_variables: i64, p_target: i64, p_easing: i64, p_start: i64, p_duration: i64, p_destroy: i64) -> i64 {
    if VariableTransition__sinit != 1 { VariableTransition__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_VariableTransition, jsize_VariableTransition);
    VariableTransition__init_9(this, p_layer, p_name, p_path, p_variables, p_target, p_easing, p_start, p_duration, p_destroy);
    if jexc != 0 { return 0; }
    return this;
}
VariableTransition__m_apply_1 :: proc(this: i64, p_progress: i64) -> i64 {
    l_progress: i64 = p_progress;
    jfm := jr_enter();
            jm_set_3(VariableTransition__uget_variables(this), VariableTransition__uget_owner(this), VariableTransition__uget_path(this), Double__s_valueOf_1((VariableTransition__uget_target(this) if jt(jb(jf(l_progress) == jf(jd(1.0)))) else jd(jf(VariableTransition__uget_initial(this)) + jf(jd(jf((jd(jf(VariableTransition__uget_target(this)) - jf(VariableTransition__uget_initial(this))))) * jf(l_progress)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
    return 0;
}

