// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport java.util.IdentityHashMap
// jimport java.util.WeakHashMap
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDMutableGrid
// jimport org.allbinary.game.layer.GDPrimitiveDrawing
// jimport org.allbinary.game.layer.GDMarchingField
// jimport org.allbinary.util.BasicArrayList

// jclass GDPlatformMotion extends Object
// jfield GDPlatformMotion bodies bounds surfaces ladders
// jref GDPlatformMotion bodies bounds surfaces ladders
// jprivate GDPlatformMotion body_1
// jprivate GDPlatformMotion nearLadder_1
GDPlatformMotion__sinit: i64 = 0;
GDPlatformMotion__sv_WHOLE_OBJECT: i64 = 0;
GDPlatformMotion__sget_WHOLE_OBJECT :: proc() -> i64 { if GDPlatformMotion__sinit != 1 { GDPlatformMotion__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDPlatformMotion__sv_WHOLE_OBJECT); }
GDPlatformMotion__sset_WHOLE_OBJECT :: proc(v: i64) -> i64 { if GDPlatformMotion__sinit != 1 { GDPlatformMotion__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDPlatformMotion__sv_WHOLE_OBJECT, v); return v; }
GDPlatformMotion__clinit :: proc() -> i64 {
    if GDPlatformMotion__sinit != 0 { return jr_classInitAgain(GDPlatformMotion__sinit, "org.allbinary.game.canvas.GDPlatformMotion"); }
    GDPlatformMotion__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDPlatformMotion__sv_WHOLE_OBJECT, jr_newArray(0));
    jr_tpop(jfm);
    if jexc != 0 { GDPlatformMotion__sinit = 2; }
    return 0;
}
GDPlatformMotion__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDPlatformMotion__uset_bodies(this, WeakHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPlatformMotion__uset_bounds(this, IdentityHashMap__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPlatformMotion__uset_surfaces(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDPlatformMotion__uset_ladders(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDPlatformMotion__initFields(this);
}
GDPlatformMotion__new_0 :: proc() -> i64 {
    if GDPlatformMotion__sinit != 1 { GDPlatformMotion__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDPlatformMotion, jsize_GDPlatformMotion);
    GDPlatformMotion__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDPlatformMotion__m_body_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_containsKey_1(GDPlatformMotion__uget_bodies(this), l_layer)) or_break jbody))), jfm) {
            jm_put_2(GDPlatformMotion__uget_bodies(this), l_layer, (jx(Body__new_0()) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        { return jr_ret(jm_get_1(GDPlatformMotion__uget_bodies(this), l_layer), jfm); }
    }
    return 0;
}
GDPlatformMotion__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDPlatformMotion__uget_surfaces(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPlatformMotion__uget_ladders(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPlatformMotion__uget_bodies(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPlatformMotion__uget_bounds(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_beginFrame_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        jm_clear_0(GDPlatformMotion__uget_surfaces(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_clear_0(GDPlatformMotion__uget_ladders(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_addLadders_1 :: proc(this: i64, p_platforms: i64) -> i64 {
    l_platforms: i64 = p_platforms;
    jfm := jr_enter();
        jm_add_1(GDPlatformMotion__uget_ladders(this), l_platforms);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_addLadders_2 :: proc(this: i64, p_platforms: i64, p_rectangles: i64) -> i64 {
    l_platforms: i64 = p_platforms;
    l_rectangles: i64 = p_rectangles;
    jfm := jr_enter();
        jm_addLadders_1(this, l_platforms);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDPlatformMotion__uget_bounds(this), l_platforms, l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_addJumpThroughTiles_2 :: proc(this: i64, p_platforms: i64, p_rectangles: i64) -> i64 {
    l_platforms: i64 = p_platforms;
    l_rectangles: i64 = p_rectangles;
    jfm := jr_enter();
    jbody: {
        jm_addSurfaces_2(this, l_platforms, l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_1 := true;
            for {
                if !jfirst_1 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_1 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_platforms)) or_break jbody))), jfm) { break; }
            jm_jumpThrough_2(this, (jx(jm_get_1(l_platforms, l_i)) or_break jbody), 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPlatformMotion__m_onLadder_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_climbing(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_nearLadder_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_mid: i64 = ji(jm_getXP_0(l_layer) + jidiv(jgetf_width(jgetf_gdObject(l_layer)), 2));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_2 := jr_own(GDPlatformMotion__uget_ladders(this)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jiterator_2 := jr_own(jm_iterator_0(jiterable_2)); defer jr_ldrop(&jiterator_2); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_2), jfm) != 0 {
                l_list: i64 = jr_own(jm_next_0(jiterator_2)); defer jr_ldrop(&l_list); jr_tpop(jfm);
                if jexc != 0 { break; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_list)) or_break jbody))), jfm) { break; }
                l_ladder: i64 = jr_own(jm_get_1(l_list, l_i)); defer jr_ldrop(&l_ladder);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt((jx(jm_isDestroyed_0(l_ladder)) or_break jbody)), jfm) {
                    { continue; }
                }
                if jr_tv(jt((jx(jm_containsKey_1(GDPlatformMotion__uget_bounds(this), l_list)) or_break jbody)), jfm) {
                    l_rectangles: i64 = jr_own(jm_get_1(GDPlatformMotion__uget_bounds(this), l_list)); defer jr_ldrop(&l_rectangles);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if true {
                        l_r: i64 = 0; jr_tpop(jfm);
                        jfirst_4 := true;
                        for {
                            if !jfirst_4 {
                                l_r = ji(l_r + 4); jr_tpop(jfm);
                            }
                            jfirst_4 = false;
                            if !jr_tv(jt(jb(l_r < (jx(jr_alen(l_rectangles)) or_break jbody))), jfm) { break; }
                        l_left: i64 = ji(jm_getXP_0(l_ladder) + jr_aget(l_rectangles, l_r));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        l_top: i64 = ji(jm_getYP_0(l_ladder) + jr_aget(l_rectangles, ji(l_r + 1)));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_mid >= l_left)) && jt(jb(l_mid < ji(l_left + (jx(jr_aget(l_rectangles, ji(l_r + 2))) or_break jbody)))))) && jt(jb((jx(jm_getY2_0(l_layer)) or_break jbody) > l_top)))) && jt(jb(jm_getYP_0(l_layer) < ji(l_top + (jx(jr_aget(l_rectangles, ji(l_r + 3))) or_break jbody)))))), jfm) {
                            { return 1; }
                        }
                        }
                    }
                    { continue; }
                }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_mid >= (jx(jm_getXP_0(l_ladder)) or_break jbody))) && jt(jb(l_mid < (jx(jm_getX2_0(l_ladder)) or_break jbody))))) && jt(jb((jx(jm_getY2_0(l_layer)) or_break jbody) > (jx(jm_getYP_0(l_ladder)) or_break jbody))))) && jt(jb((jx(jm_getYP_0(l_layer)) or_break jbody) < (jx(jm_getY2_0(l_ladder)) or_break jbody))))), jfm) {
                    { return 1; }
                }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_addSurfaces_1 :: proc(this: i64, p_platforms: i64) -> i64 {
    l_platforms: i64 = p_platforms;
    jfm := jr_enter();
        jm_add_1(GDPlatformMotion__uget_surfaces(this), l_platforms);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_contains_3 :: proc(this: i64, p_target: i64, p_x: i64, p_y: i64) -> i64 {
    l_target: i64 = p_target;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_5 := jr_own((jx(jm_keySet_0(GDPlatformMotion__uget_bounds(this))) or_break jbody)); defer jr_ldrop(&jiterable_5); jr_tpop(jfm);
            jiterator_5 := jr_own(jm_iterator_0(jiterable_5)); defer jr_ldrop(&jiterator_5); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_5), jfm) != 0 {
                l_list: i64 = jr_own(jm_next_0(jiterator_5)); defer jr_ldrop(&l_list); jr_tpop(jfm);
                if jexc != 0 { break; }
            if jr_tv(jt(jnot((jx(jm_contains_1(l_list, l_target)) or_break jbody))), jfm) {
                { continue; }
            }
            l_rectangles: i64 = jr_own(jm_get_1(GDPlatformMotion__uget_bounds(this), l_list)); defer jr_ldrop(&l_rectangles);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_r: i64 = 0; jr_tpop(jfm);
                jfirst_6 := true;
                for {
                    if !jfirst_6 {
                        l_r = ji(l_r + 4); jr_tpop(jfm);
                    }
                    jfirst_6 = false;
                    if !jr_tv(jt(jb(l_r < (jx(jr_alen(l_rectangles)) or_break jbody))), jfm) { break; }
                l_left: i64 = ji(jm_getXP_0(l_target) + jr_aget(l_rectangles, l_r));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_top: i64 = ji(jm_getYP_0(l_target) + jr_aget(l_rectangles, ji(l_r + 1)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(l_x >= l_left)) && jt(jb(l_x < ji(l_left + (jx(jr_aget(l_rectangles, ji(l_r + 2))) or_break jbody)))))) && jt(jb(l_y >= l_top)))) && jt(jb(l_y < ji(l_top + (jx(jr_aget(l_rectangles, ji(l_r + 3))) or_break jbody)))))), jfm) {
                    { return 1; }
                }
                }
            }
            { return 0; }
            }
        }
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jt(jb(l_x >= (jx(jm_getXP_0(l_target)) or_break jbody))) && jt(jb(l_x < (jx(jm_getX2_0(l_target)) or_break jbody))))) && jt(jb(l_y >= (jx(jm_getYP_0(l_target)) or_break jbody))))) && jt(jb(l_y < jm_getY2_0(l_target)))), jfm); }
    }
    return 0;
}
GDPlatformMotion__m_addSurfaces_2 :: proc(this: i64, p_platforms: i64, p_rectangles: i64) -> i64 {
    l_platforms: i64 = p_platforms;
    l_rectangles: i64 = p_rectangles;
    jfm := jr_enter();
        jm_addSurfaces_1(this, l_platforms);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_put_2(GDPlatformMotion__uget_bounds(this), l_platforms, l_rectangles);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_falling_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jb(jf(jgetf_vy(jm_body_1(this, l_layer))) > jf(jd(0.0))), jfm); }
    return 0;
}
GDPlatformMotion__m_grounded_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_grounded(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_markFootOrigin_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        jsetf_footOrigin((jx(jm_body_1(this, l_layer)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_canJump_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jnot(jgetf_paused(l_body))) && jt((jb(jt(jgetf_canJump(l_body)) || jt(jb(jgetf_remainingMillis(l_body) > 0)))))), jfm); }
    return 0;
}
GDPlatformMotion__m_allowJump_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        jsetf_canJump((jx(jm_body_1(this, l_layer)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_jumpSpeed_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_jumpSpeed(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_configureEvaluator_6 :: proc(this: i64, p_characters: i64, p_gravity: i64, p_maxFall: i64, p_maxSpeed: i64, p_sustain: i64, p_height: i64) -> i64 {
    l_characters: i64 = p_characters;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    l_maxSpeed: i64 = p_maxSpeed;
    l_sustain: i64 = p_sustain;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_7 := true;
            for {
                if !jfirst_7 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_7 = false;
                if !jr_tv(jt(jb(l_index < (jx(jm_size_0(l_characters)) or_break jbody))), jfm) { break; }
            l_layer: i64 = jr_own(jm_get_1(l_characters, l_index)); defer jr_ldrop(&l_layer);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jgetf_evaluator(l_body)) or_break jbody)), jfm) {
                { continue; }
            }
            jsetf_evaluator(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_gravity(l_body, l_gravity);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxFall(l_body, l_maxFall);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_maxSpeed(l_body, l_maxSpeed);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_setJumpSustain_2(this, l_layer, l_sustain);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_jumpHeight_2(this, l_layer, l_height);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDPlatformMotion__m_gravity_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_gravity(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_maxFall_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_maxFall(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_sustain_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_sustainDuration(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_gravity_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_gravity(l_body, jr_dmax(jd(0.0), l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_customGravity(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_maxFall_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maxFall(l_body, jr_dmax(jd(0.0), l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_customMaxFall(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_sustain_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_sustainDuration(l_body, jr_dmax(jd(0.0), l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_customSustain(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_jumpHeight_2 :: proc(this: i64, p_layer: i64, p_height: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_height: i64 = p_height;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_jumpSpeed_2(this, l_layer, (jx(GDPlatformerTrajectory__s_speedForHeight_4(l_height, jgetf_sustainDuration(l_body), jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_drawJump_2 :: proc(this: i64, p_layer: i64, p_painter: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_painter: i64 = p_painter;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_frequency: i64 = 30;
        l_samples: i64 = ji(3 * l_frequency);
        jr_tpop(jfm);
        l_x: i64 = jr_own(jr_newArray(l_samples)); defer jr_ldrop(&l_x);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_held: i64 = jr_own(jr_newArray(l_samples)); defer jr_ldrop(&l_held);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_released: i64 = jr_own(jr_newArray(l_samples)); defer jr_ldrop(&l_released);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = jm_maximumSpeed_1(this, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_8 := true;
            for {
                if !jfirst_8 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_8 = false;
                if !jr_tv(jt(jb(l_index < l_samples)), jfm) { break; }
            l_time: i64 = jd(jf(jl2d(l_index)) / jf(jl2d(l_frequency)));
            jr_tpop(jfm);
            jr_aset(l_x, l_index, ji(Math__s_round_1(jd(jf(l_speed) * jf(l_time)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_held, l_index, ji(Math__s_round_1((jx(GDPlatformerTrajectory__s_jumpY_5(l_time, jgetf_sustainDuration(l_body), jgetf_jumpSpeed(l_body), jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody))) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(l_released, l_index, ji(Math__s_round_1((jx(GDPlatformerTrajectory__s_jumpY_5(l_time, jd(0.0), jgetf_jumpSpeed(l_body), jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody))) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        jm_drawBand_3(l_painter, l_x, l_held, l_released);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_evaluateJump_4 :: proc(this: i64, p_layer: i64, p_property: i64, p_value: i64, p_sustain: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_property: i64 = p_property;
    l_value: i64 = p_value;
    l_sustain: i64 = p_sustain;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_speed: i64 = jgetf_jumpSpeed(l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equals_1(l_property, jr_str("JumpY"))) or_break jbody)), jfm) {
            { return jr_tv(GDPlatformerTrajectory__s_jumpY_5(l_value, l_sustain, l_speed, jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody)), jfm); }
        }
        if jr_tv(jt(jb(jt((jx(jm_equals_1(l_property, jr_str("JumpPeakTime"))) or_break jbody)) || jt((jx(jm_equals_1(l_property, jr_str("JumpPeakY"))) or_break jbody)))), jfm) {
            l_peak: i64 = GDPlatformerTrajectory__s_peakTime_4(l_sustain, l_speed, jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv((l_peak if jt(jm_equals_1(l_property, jr_str("JumpPeakTime"))) else GDPlatformerTrajectory__s_jumpY_5(l_peak, l_sustain, l_speed, jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody))), jfm); }
        }
        { return jr_tv(GDPlatformerTrajectory__s_crossingTime_6(l_value, jm_equals_1(l_property, jr_str("JumpDownTime")), l_sustain, l_speed, jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody)), jfm); }
    }
    return 0;
}
GDPlatformMotion__m_jumpSpeed_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_value: i64 = p_value;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_jumpSpeed(l_body, jr_dmax(jd(0.0), l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_customJumpSpeed(l_body, 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_coyoteTime_2 :: proc(this: i64, p_layer: i64, p_seconds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_initialStep(l_body)) or_break jbody)), jfm) {
            jsetf_canJump(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_graceMillis(l_body, jr_lmax(0, Math__s_round_1(jd(jf(l_seconds) * jf(jd(1000.0))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_canCoyoteJump_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jb(jgetf_remainingMillis(jm_body_1(this, l_layer)) > 0), jfm); }
    return 0;
}
GDPlatformMotion__m_jumping_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt(jnot((jx(jm_onLadder_1(this, l_layer)) or_break jbody))) && jt(jb(jf(jgetf_vy(jm_body_1(this, l_layer))) < jf(jd(0.0))))), jfm); }
    }
    return 0;
}
GDPlatformMotion__m_hasBodies_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jnot(jm_isEmpty_0(GDPlatformMotion__uget_bodies(this))), jfm); }
    return 0;
}
GDPlatformMotion__m_usesLayerBounds_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jb(jt((jx(jm_containsKey_1(GDPlatformMotion__uget_bodies(this), l_layer)) or_break jbody)) && jt(jb(jf(jgetf_maxSpeed(jm_body_1(this, l_layer))) > jf(jd(0.0))))), jfm); }
    }
    return 0;
}
GDPlatformMotion__m_horizontalSpeed_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        { return jr_tv(jgetf_vx(jm_body_1(this, l_layer)), jfm); }
    return 0;
}
GDPlatformMotion__m_moving_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jt(jb(jf(jgetf_vx(l_body)) != jf(jd(0.0)))) || jt(jb(jf(jgetf_vy(l_body)) != jf(jd(0.0)))))) || jt(jb(jgetf_move(l_body) != 0))), jfm); }
    return 0;
}
GDPlatformMotion__m_movingEvenALittle_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jb(jt(jb(jf(jgetf_vx(l_body)) != jf(jd(0.0)))) || jt(jb(jf(jgetf_vy(l_body)) != jf(jd(0.0))))), jfm); }
    return 0;
}
GDPlatformMotion__m_setMaximumSpeed_2 :: proc(this: i64, p_layer: i64, p_value: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_value: i64 = p_value;
    jfm := jr_enter();
    jbody: {
        jsetf_speedLimit((jx(jm_body_1(this, l_layer)) or_break jbody), jr_dmax(jd(0.0), l_value));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_maximumSpeed_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv((jgetf_speedLimit(l_body) if jt(jb(jf(jgetf_speedLimit(l_body)) >= jf(jd(0.0)))) else jgetf_maxSpeed(l_body)), jfm); }
    return 0;
}
GDPlatformMotion__m_ignoreControls_2 :: proc(this: i64, p_layer: i64, p_ignore: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_ignore: i64 = p_ignore;
    jfm := jr_enter();
    jbody: {
        jsetf_ignoreControls((jx(jm_body_1(this, l_layer)) or_break jbody), l_ignore);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_jumpThrough_2 :: proc(this: i64, p_layer: i64, p_jumpThrough: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_jumpThrough: i64 = p_jumpThrough;
    jfm := jr_enter();
    jbody: {
        jsetf_jumpThrough((jx(jm_body_1(this, l_layer)) or_break jbody), l_jumpThrough);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_active_2 :: proc(this: i64, p_layer: i64, p_active: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_active: i64 = p_active;
    jfm := jr_enter();
    jbody: {
        jsetf_paused((jx(jm_body_1(this, l_layer)) or_break jbody), jnot(l_active));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_configureDive_4 :: proc(this: i64, p_layer: i64, p_speed: i64, p_gravity: i64, p_limit: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_speed: i64 = p_speed;
    l_gravity: i64 = p_gravity;
    l_limit: i64 = p_limit;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_diveSpeed(l_body, l_speed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_diveGravity(l_body, l_gravity);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_diveLimit(l_body, l_limit);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_configureDash_7 :: proc(this: i64, p_layer: i64, p_initial: i64, p_acceleration: i64, p_maximum: i64, p_gravity: i64, p_minimumTime: i64, p_maximumTime: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_initial: i64 = p_initial;
    l_acceleration: i64 = p_acceleration;
    l_maximum: i64 = p_maximum;
    l_gravity: i64 = p_gravity;
    l_minimumTime: i64 = p_minimumTime;
    l_maximumTime: i64 = p_maximumTime;
    jfm := jr_enter();
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_dashInitial(l_body, l_initial);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_dashAcceleration(l_body, l_acceleration);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_dashMax(l_body, l_maximum);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_dashGravity(l_body, l_gravity);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_minDuration(l_body, l_minimumTime);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_maxDuration(l_body, l_maximumTime);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDPlatformMotion__m_dash_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    jfm := jr_enter();
    jbody: {
        jsetf_dashHeld((jx(jm_body_1(this, l_layer)) or_break jbody), 1);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_dive_1 :: proc(this: i64, p_layer: i64) -> i64 {
    l_layer: i64 = p_layer;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jgetf_paused(l_body)) or_break jbody))) && jt(jnot((jx(jgetf_grounded(l_body)) or_break jbody))))) && jt(jnot((jx(jgetf_diving(l_body)) or_break jbody))))) && jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) != jf(jd(0.0)))))), jfm) {
            jsetf_requestDive(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPlatformMotion__m_setJumpSustain_2 :: proc(this: i64, p_layer: i64, p_seconds: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_seconds: i64 = p_seconds;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jgetf_customSustain(l_body)) or_break jbody))), jfm) {
            jsetf_sustainDuration(l_body, jr_dmax(jd(0.0), l_seconds));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPlatformMotion__m_mapControls_6 :: proc(this: i64, p_layer: i64, p_up: i64, p_left: i64, p_down: i64, p_right: i64, p_jump: i64) -> i64 {
    l_layer: i64 = jr_own(p_layer); defer jr_ldrop(&l_layer);
    l_up: i64 = p_up;
    l_left: i64 = p_left;
    l_down: i64 = p_down;
    l_right: i64 = p_right;
    l_jump: i64 = p_jump;
    jfm := jr_enter();
    jbody: {
        jsetf_controls((jx(jm_body_1(this, l_layer)) or_break jbody), jr_arrayOfR([]i64{l_up, l_left, l_down, l_right, l_jump}));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_remappedControls_3 :: proc(this: i64, p_layer: i64, p_state: i64, p_defaults: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_defaults: i64 = p_defaults;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb((jx(jr_alen(jgetf_controls(l_body))) or_break jbody) == 0)), jfm) {
            if jr_tv(jt(l_defaults), jfm) {
                jm_defaultControls_2(this, l_layer, l_state);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jgetf_ignoreControls(l_body)) or_break jbody)) || jt((jx(jgetf_paused(l_body)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 0)) or_break jbody))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Up"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 1)) or_break jbody))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Left"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 2)) or_break jbody))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Down"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 3)) or_break jbody))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Right"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_jumpHeld(l_body, (jx(jm_held_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 4)) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_justPressed_1(l_state, (jx(jr_aget(jgetf_controls(l_body), 4)) or_break jbody))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Jump"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPlatformMotion__m_defaultControls_2 :: proc(this: i64, p_layer: i64, p_state: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jgetf_ignoreControls(l_body)) or_break jbody)) || jt((jx(jgetf_paused(l_body)) or_break jbody)))), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jnot((jx(jm_isEmpty_0(GDPlatformMotion__uget_ladders(this))) or_break jbody))), jfm) {
            if jr_tv(jt((jx(jm_held_1(l_state, jr_str("Up"))) or_break jbody)), jfm) {
                jm_control_2(this, l_layer, jr_str("Up"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt((jx(jm_held_1(l_state, jr_str("Down"))) or_break jbody)), jfm) {
                jm_control_2(this, l_layer, jr_str("Down"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, jr_str("Left"))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Left"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_held_1(l_state, jr_str("Right"))) or_break jbody)), jfm) {
            jm_control_2(this, l_layer, jr_str("Right"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_jumpHeld(l_body, jb(jt(jb(jt((jx(jm_held_1(l_state, jr_str("Space"))) or_break jbody)) || jt((jx(jm_held_1(l_state, jr_str("Up"))) or_break jbody)))) || jt((jx(jm_held_1(l_state, jr_str("LShift"))) or_break jbody))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt((jx(jm_justPressed_1(l_state, jr_str("Space"))) or_break jbody)) || jt((jx(jm_justPressed_1(l_state, jr_str("Up"))) or_break jbody)))) || jt((jx(jm_justPressed_1(l_state, jr_str("LShift"))) or_break jbody)))), jfm) {
            jm_control_2(this, l_layer, jr_str("Jump"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPlatformMotion__m_touchControls_5 :: proc(this: i64, p_layer: i64, p_state: i64, p_mapper: i64, p_sticks: i64, p_buttons: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_state: i64 = p_state;
    l_mapper: i64 = p_mapper;
    l_sticks: i64 = p_sticks;
    l_buttons: i64 = p_buttons;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jgetf_paused(l_body)) or_break jbody)) || jt(jnot((jx(jm_enabled_2(l_state, l_layer, l_mapper)) or_break jbody))))), jfm) {
            jsetf_touchJumpHeld(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return 0; }
        }
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_9 := true;
            for {
                if !jfirst_9 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_9 = false;
                if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_sticks)) or_break jbody))), jfm) { break; }
            l_stick: i64 = jr_own(jm_get_1(l_sticks, l_i)); defer jr_ldrop(&l_stick);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jf((jx(jm_joystick_2(l_state, l_stick, 0)) or_break jbody)) <= jf(jd(0.2)))), jfm) {
                { continue; }
            }
            l_direction: i64 = jm_joystick_2(l_state, l_stick, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_angle: i64 = jr_dabs(l_direction);
            jr_tpop(jfm);
            if jr_tv(jt(jb(jf(l_angle) < jf(jd(67.5)))), jfm) {
                jm_control_2(this, l_layer, jr_str("Right"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jf(l_angle) > jf(jd(112.5)))), jfm) {
                jm_control_2(this, l_layer, jr_str("Left"));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jm_isEmpty_0(GDPlatformMotion__uget_ladders(this))) or_break jbody))) && jt(jb(jf(l_angle) > jf(jd(22.5)))))) && jt(jb(jf(l_angle) < jf(jd(157.5)))))), jfm) {
                jm_control_2(this, l_layer, (jr_str("Up") if jt(jb(jf(l_direction) < jf(jd(0.0)))) else jr_str("Down")));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            { break; }
            }
        }
        l_pressed: i64 = jm_pressingAny_1(l_state, l_buttons);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(l_pressed) && jt(jnot((jx(jgetf_touchJumpHeld(l_body)) or_break jbody))))), jfm) {
            jm_control_2(this, l_layer, jr_str("Jump"));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_touchJumpHeld(l_body, l_pressed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_jumpHeld(l_body, (jgetf_jumpHeld(l_body) | l_pressed));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDPlatformMotion__m_control_2 :: proc(this: i64, p_layer: i64, p_command: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_command: i64 = p_command;
    jfm := jr_enter();
    jbody: {
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Jump"), l_command)) or_break jbody)), jfm) {
            jsetf_jump(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_jumpHeld(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Ladder"), l_command)) or_break jbody)), jfm) {
            jsetf_grabLadder(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Up"), l_command)) or_break jbody)), jfm) {
            jsetf_climb(l_body, (-1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Down"), l_command)) or_break jbody)), jfm) {
            jsetf_climb(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Right"), l_command)) or_break jbody)), jfm) {
            jsetf_move(l_body, ji(jgetf_move(l_body) + 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jm_equalsIgnoreCase_1(jr_str("Left"), l_command)) or_break jbody)), jfm) {
            jsetf_move(l_body, ji(jgetf_move(l_body) - 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
    }
    return 0;
}
GDPlatformMotion__m_step_8 :: proc(this: i64, p_layer: i64, p_elapsed: i64, p_gravity: i64, p_maxFall: i64, p_jump: i64, p_maxSpeed: i64, p_acceleration: i64, p_deceleration: i64) -> i64 {
    l_layer: i64 = p_layer;
    l_elapsed: i64 = p_elapsed;
    l_gravity: i64 = p_gravity;
    l_maxFall: i64 = p_maxFall;
    l_jump: i64 = p_jump;
    l_maxSpeed: i64 = p_maxSpeed;
    l_acceleration: i64 = p_acceleration;
    l_deceleration: i64 = p_deceleration;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(l_elapsed <= 0)) || jt((jx(jm_isDestroyed_0(l_layer)) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_body: i64 = jr_own(jm_body_1(this, l_layer)); defer jr_ldrop(&l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jnot((jx(jgetf_customJumpSpeed(l_body)) or_break jbody))), jfm) {
            jsetf_jumpSpeed(l_body, l_jump);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jgetf_customGravity(l_body)) or_break jbody))), jfm) {
            jsetf_gravity(l_body, l_gravity);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jnot((jx(jgetf_customMaxFall(l_body)) or_break jbody))), jfm) {
            jsetf_maxFall(l_body, l_maxFall);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt((jx(jgetf_paused(l_body)) or_break jbody)), jfm) {
            { return 0; }
        }
        jsetf_maxSpeed(l_body, l_maxSpeed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_limit: i64 = jm_maximumSpeed_1(this, l_layer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_seconds: i64 = jd(jf(jl2d(jr_lmin(l_elapsed, 100))) / jf(jd(1000.0)));
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jgetf_remainingMillis(l_body)) or_break jbody) > 0)), jfm) {
            jsetf_remainingMillis(l_body, jr_lmax(0, jlsub((jx(jgetf_remainingMillis(l_body)) or_break jbody), l_elapsed)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_ladder: i64 = jb(jt((jb(jt(jnot((jx(jm_isEmpty_0(GDPlatformMotion__uget_ladders(this))) or_break jbody))) && jt((jb(jt(jb(jt((jx(jgetf_climbing(l_body)) or_break jbody)) || jt((jx(jgetf_grabLadder(l_body)) or_break jbody)))) || jt(jb((jx(jgetf_climb(l_body)) or_break jbody) != 0)))))))) && jt(jm_nearLadder_1(this, l_layer)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_climbing(l_body, jb(jt(l_ladder) && jt((jb(jt(jnot((jx(jgetf_jump(l_body)) or_break jbody))) || jt(jb((jx(jgetf_climb(l_body)) or_break jbody) != 0)))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_grabLadder(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_climbing(l_body)) or_break jbody)), jfm) {
            jsetf_jump(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_canJump(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_sustainLeft(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_takingOff: i64 = jb(jt((jb(jt(jgetf_canJump(l_body)) || jt(jb(jgetf_remainingMillis(l_body) > 0))))) && jt(jgetf_jump(l_body)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(l_takingOff), jfm) {
            jsetf_remainingMillis(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jd(-jf((jx(jgetf_jumpSpeed(l_body)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jgetf_evaluator(l_body)) or_break jbody)), jfm) {
                jsetf_flightTime(l_body, jd(0.0));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_flightSpeed(l_body, (jx(jgetf_jumpSpeed(l_body)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_flightSustain(l_body, (jx(jgetf_sustainDuration(l_body)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_sustainLeft(l_body, (jx(jgetf_sustainDuration(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_canJump(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_jump(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jgetf_dashing(l_body)) or_break jbody))) && jt(jb((jx(jgetf_move(l_body)) or_break jbody) != 0)))), jfm) {
            jsetf_facing(l_body, ((-1) if jt(jb((jx(jgetf_move(l_body)) or_break jbody) < 0)) else 1));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt((jx(jgetf_dashHeld(l_body)) or_break jbody)) && jt((jx(jgetf_dashReady(l_body)) or_break jbody)))) && jt(jb(jf((jx(jgetf_maxDuration(l_body)) or_break jbody)) > jf(jd(0.0)))))), jfm) {
            jsetf_dashReady(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dashing(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_dashTime(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vx(l_body, jd(jf(jl2d(jgetf_facing(l_body))) * jf((jx(jgetf_dashInitial(l_body)) or_break jbody))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt((jx(jgetf_dashing(l_body)) or_break jbody)) && jt((jb(jt(jb(jt((jx(jgetf_requestDive(l_body)) or_break jbody)) || jt(jb(jf(jgetf_dashTime(l_body)) >= jf((jx(jgetf_maxDuration(l_body)) or_break jbody)))))) || jt((jb(jt(jnot((jx(jgetf_dashHeld(l_body)) or_break jbody))) && jt(jb(jf(jgetf_dashTime(l_body)) >= jf((jx(jgetf_minDuration(l_body)) or_break jbody)))))))))))), jfm) {
            jsetf_dashing(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jnot((jx(jgetf_dashHeld(l_body)) or_break jbody))) && jt((jx(jgetf_grounded(l_body)) or_break jbody)))) && jt(jnot((jx(jgetf_dashing(l_body)) or_break jbody))))), jfm) {
            jsetf_dashReady(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_dashHeld(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_dashing(l_body)) or_break jbody)), jfm) {
            jsetf_dashTime(l_body, jd(jf(jgetf_dashTime(l_body)) + jf(l_seconds)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vx(l_body, jd(jf(jl2d(jgetf_facing(l_body))) * jf(jr_dmin(jgetf_dashMax(l_body), jd(jf(jr_dabs(jgetf_vx(l_body))) + jf(jd(jf((jx(jgetf_dashAcceleration(l_body)) or_break jbody)) * jf(l_seconds))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb((jx(jgetf_move(l_body)) or_break jbody) != 0)), jfm) {
            jsetf_vx(l_body, jr_dmax(jd(-jf(l_limit)), jr_dmin(l_limit, jd(jf(jgetf_vx(l_body)) + jf(jd(jf(jd(jf(Math__s_signum_1((jx(jd2f(jl2d(jgetf_move(l_body)))) or_break jbody))) * jf(l_acceleration))) * jf(l_seconds)))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_vx(l_body, jd(jf(Math__s_signum_1(jgetf_vx(l_body))) * jf(jr_dmax(jd(0.0), jd(jf(jr_dabs((jx(jgetf_vx(l_body)) or_break jbody))) - jf(jd(jf(l_deceleration) * jf(l_seconds))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_move(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jgetf_requestDive(l_body)) or_break jbody)) && jt(jb(jf((jx(jgetf_diveLimit(l_body)) or_break jbody)) > jf(jd(0.0)))))), jfm) {
            jsetf_diving(l_body, 1);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainingMillis(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_canJump(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, (jx(jgetf_diveSpeed(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_requestDive(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jnot((jx(jgetf_jumpHeld(l_body)) or_break jbody))) && jt((jx(jgetf_evaluator(l_body)) or_break jbody)))), jfm) {
            jsetf_flightSustain(l_body, jr_dmin(jgetf_flightTime(l_body), (jx(jgetf_flightSustain(l_body)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jgetf_jumpHeld(l_body)) or_break jbody))) || jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) >= jf(jd(0.0)))))) || jt((jx(jgetf_dashing(l_body)) or_break jbody)))) || jt((jx(jgetf_diving(l_body)) or_break jbody)))), jfm) {
            jsetf_sustainLeft(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_jumpHeld(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_sustained: i64 = jr_dmin(l_seconds, jgetf_sustainLeft(l_body));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_sustainLeft(l_body, jd(jf(jgetf_sustainLeft(l_body)) - jf(l_sustained)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_remainderX(l_body, jd(jf(jgetf_remainderX(l_body)) + jf(jd(jf((jx(jgetf_vx(l_body)) or_break jbody)) * jf(l_seconds)))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt(jb(jt(jb(jt(jb(jt((jx(jgetf_evaluator(l_body)) or_break jbody)) && jt(jb(jf((jx(jgetf_flightSpeed(l_body)) or_break jbody)) > jf(jd(0.0)))))) && jt(jnot((jx(jgetf_diving(l_body)) or_break jbody))))) && jt(jnot((jx(jgetf_dashing(l_body)) or_break jbody))))) && jt(jnot((jx(jgetf_climbing(l_body)) or_break jbody))))), jfm) {
            l_before: i64 = GDPlatformerTrajectory__s_jumpY_5(jgetf_flightTime(l_body), jgetf_flightSustain(l_body), jgetf_flightSpeed(l_body), jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_flightTime(l_body, jd(jf(jgetf_flightTime(l_body)) + jf(l_seconds)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_after: i64 = GDPlatformerTrajectory__s_jumpY_5(jgetf_flightTime(l_body), jgetf_flightSustain(l_body), jgetf_flightSpeed(l_body), jgetf_gravity(l_body), (jx(jgetf_maxFall(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, jd(jf((jd(jf(l_after) - jf(l_before)))) / jf(l_seconds)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainderY(l_body, jd(jf(jgetf_remainderY(l_body)) + jf(jd(jf(l_after) - jf(l_before)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else {
            jsetf_flightSpeed(l_body, jd(0.0));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_vy(l_body, (jr_dmin(jgetf_diveLimit(l_body), jd(jf(jgetf_vy(l_body)) + jf(jd(jf((jx(jgetf_diveGravity(l_body)) or_break jbody)) * jf(l_seconds))))) if jt(jgetf_diving(l_body)) else jr_dmin(jgetf_maxFall(l_body), jd(jf(jgetf_vy(l_body)) + jf(jd(jf((((jx(jgetf_dashGravity(l_body)) or_break jbody) if jt(jgetf_dashing(l_body)) else (jx(jgetf_gravity(l_body)) or_break jbody)))) * jf((jd(jf(l_seconds) - jf(l_sustained))))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt((jx(jgetf_climbing(l_body)) or_break jbody)), jfm) {
                jsetf_vy(l_body, jd(jf((jx(jl2d(jgetf_climb(l_body))) or_break jbody)) * jf(l_limit)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jsetf_remainderY(l_body, jd(jf(jgetf_remainderY(l_body)) + jf(jd(jf((jx(jgetf_vy(l_body)) or_break jbody)) * jf(l_seconds)))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_climb(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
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
        l_x: i64 = ji(jm_getXP_0(l_layer) + l_dx);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(jm_getYP_0(l_layer) + l_dy);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_height: i64 = ji((jx(jm_getY2_0(l_layer)) or_break jbody) - jm_getYP_0(l_layer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_wasGrounded: i64 = jgetf_grounded(l_body);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jsetf_grounded(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_10 := jr_own(GDPlatformMotion__uget_surfaces(this)); defer jr_ldrop(&jiterable_10); jr_tpop(jfm);
            jiterator_10 := jr_own(jm_iterator_0(jiterable_10)); defer jr_ldrop(&jiterator_10); jr_tpop(jfm);
            for jexc == 0 && jr_tv(jm_hasNext_0(jiterator_10), jfm) != 0 {
                l_platforms: i64 = jr_own(jm_next_0(jiterator_10)); defer jr_ldrop(&l_platforms); jr_tpop(jfm);
                if jexc != 0 { break; }
            l_fixed: i64 = jr_own(jm_getOrDefault_2(GDPlatformMotion__uget_bounds(this), l_platforms, GDPlatformMotion__sget_WHOLE_OBJECT())); defer jr_ldrop(&l_fixed);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_11 := true;
                for {
                    if !jfirst_11 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_11 = false;
                    if !jr_tv(jt(jb(l_i < (jx(jm_size_0(l_platforms)) or_break jbody))), jfm) { break; }
                l_platform: i64 = jr_own(jm_get_1(l_platforms, l_i)); defer jr_ldrop(&l_platform);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(l_platform == l_layer)) || jt((jx(jm_isDestroyed_0(l_platform)) or_break jbody)))), jfm) {
                    { continue; }
                }
                l_field: i64 = jb((jx(jgetf_field(l_platform)) or_break jbody) != GDMarchingField__sget_EMPTY());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_grid: i64 = jb((jx(jgetf_grid(l_platform)) or_break jbody) != GDMutableGrid__sget_EMPTY());
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_rectangles: i64 = jr_own((jm_hitboxes_0((jx(jgetf_field(l_platform)) or_break jbody)) if jt(l_field) else (jgetf_bounds(jgetf_grid(l_platform)) if jt(l_grid) else l_fixed))); defer jr_ldrop(&l_rectangles);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_whole: i64 = jb(jr_alen(l_rectangles) == 0);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt((jb(jt(l_field) || jt(l_grid)))) && jt(l_whole))), jfm) {
                    { continue; }
                }
                if true {
                    l_r: i64 = 0; jr_tpop(jfm);
                    jfirst_12 := true;
                    for {
                        if !jfirst_12 {
                            l_r = ji(l_r + 4); jr_tpop(jfm);
                        }
                        jfirst_12 = false;
                        if !jr_tv(jt(jb(l_r < jr_lmax(4, (jx(jr_alen(l_rectangles)) or_break jbody)))), jfm) { break; }
                    l_left: i64 = ji(((0 if jt(l_field) else jm_getXP_0(l_platform))) + ((0 if jt(l_whole) else jr_aget(l_rectangles, l_r))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_right: i64 = (jm_getX2_0(l_platform) if jt(l_whole) else ji(l_left + jr_aget(l_rectangles, ji(l_r + 2))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(l_x >= l_right)) || jt(jb(ji((jx(jm_getX2_0(l_layer)) or_break jbody) + l_dx) <= l_left)))), jfm) {
                        { continue; }
                    }
                    l_top: i64 = ji(((0 if jt(l_field) else jm_getYP_0(l_platform))) + ((0 if jt(l_whole) else jr_aget(l_rectangles, ji(l_r + 1)))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_bottom: i64 = (jm_getY2_0(l_platform) if jt(l_whole) else ji(l_top + jr_aget(l_rectangles, ji(l_r + 3))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_footAtTop: i64 = jb(jt(jb(jt((jx(jgetf_initialStep(l_body)) or_break jbody)) && jt((jx(jgetf_footOrigin(l_body)) or_break jbody)))) && jt(jb(jm_getYP_0(l_layer) == l_top)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_startsOnFloor: i64 = jb(jt(jb(jt(jb(jt((jb(jt((jx(jgetf_initialStep(l_body)) or_break jbody)) || jt(l_grid)))) && jt(jnot((jx(jgetf_jumpThrough(jm_body_1(this, l_platform))) or_break jbody))))) && jt((jb(jt(l_footAtTop) || jt(jb(ji((jx(jm_getYP_0(l_layer)) or_break jbody) + jidiv(l_height, 2)) <= l_top))))))) && jt(jb(jm_getY2_0(l_layer) > l_top)));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(jt(jb(jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) >= jf(jd(0.0)))) && jt((jb(jt(jb((jx(jm_getY2_0(l_layer)) or_break jbody) <= l_top)) || jt(l_startsOnFloor)))))) && jt(jb(ji(l_y + l_height) >= l_top)))), jfm) {
                        l_y = ji(l_top - l_height);
                        jr_tpop(jfm);
                        jsetf_flightSpeed(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_grounded(l_body, 1);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_diving(l_body, 0);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_canJump(l_body, 1);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_vy(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_remainderY(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    } else if jr_tv(jt(jb(jt(jb(jt(jb(jt(jnot((jx(jgetf_jumpThrough(jm_body_1(this, l_platform))) or_break jbody))) && jt(jb(jf((jx(jgetf_vy(l_body)) or_break jbody)) < jf(jd(0.0)))))) && jt(jb((jx(jm_getYP_0(l_layer)) or_break jbody) >= l_bottom)))) && jt(jb(l_y <= l_bottom)))), jfm) {
                        l_y = l_bottom;
                        jr_tpop(jfm);
                        jsetf_flightSpeed(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_vy(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                        jsetf_remainderY(l_body, jd(0.0));
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jgetf_grounded(l_body)) or_break jbody)), jfm) {
            jsetf_remainingMillis(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        } else if jr_tv(jt(jb(jt(jb(jt(l_wasGrounded) && jt(jnot(l_takingOff)))) && jt(jb((jx(jgetf_graceMillis(l_body)) or_break jbody) >= 0)))), jfm) {
            jsetf_canJump(l_body, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_remainingMillis(l_body, (jx(jgetf_graceMillis(l_body)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        jsetf_initialStep(l_body, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_layer, l_x, l_y, (jx(jm_getZP_0(l_layer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_updateGDObject_1(l_layer, l_elapsed);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}

// jclass Body extends Object
// jfield Body controls vx vy remainderX remainderY grounded footOrigin graceMillis remainingMillis initialStep paused canJump jump jumpHeld touchJumpHeld jumpSpeed customJumpSpeed evaluator customSustain gravity maxFall customGravity customMaxFall flightTime flightSpeed flightSustain sustainLeft sustainDuration diving requestDive dashHeld dashing dashReady facing dashTime dashInitial dashAcceleration dashMax dashGravity minDuration maxDuration diveSpeed diveGravity diveLimit move speedLimit maxSpeed ignoreControls jumpThrough climbing grabLadder climb
// jref Body controls
// jouter Body GDPlatformMotion
Body__sinit: i64 = 0;
Body__clinit :: proc() -> i64 {
    if Body__sinit != 0 { return jr_classInitAgain(Body__sinit, "org.allbinary.game.canvas.GDPlatformMotion$Body"); }
    Body__sinit = 1;
    Object__clinit();
    if jexc != 0 { Body__sinit = 2; }
    return 0;
}
Body__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    Body__uset_controls(this, jr_newArrayR(0));
    jr_tpop(jfm);
    Body__uset_graceMillis(this, (-1));
    jr_tpop(jfm);
    Body__uset_initialStep(this, 1);
    jr_tpop(jfm);
    Body__uset_canJump(this, 1);
    jr_tpop(jfm);
    Body__uset_gravity(this, jd(1000.0));
    jr_tpop(jfm);
    Body__uset_maxFall(this, jd(700.0));
    jr_tpop(jfm);
    Body__uset_dashReady(this, 1);
    jr_tpop(jfm);
    Body__uset_facing(this, 1);
    jr_tpop(jfm);
    Body__uset_speedLimit(this, jl2d((-1)));
    jr_tpop(jfm);
    return 0;
}
Body__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Body__initFields(this);
}
Body__new_0 :: proc() -> i64 {
    if Body__sinit != 1 { Body__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Body, jsize_Body);
    Body__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}

