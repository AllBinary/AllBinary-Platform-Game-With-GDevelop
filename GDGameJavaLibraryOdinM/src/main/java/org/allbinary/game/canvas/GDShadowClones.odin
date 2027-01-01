// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport java.util.ArrayList
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject

// jclass GDShadowClones extends Object
// jfield GDShadowClones owner clones history head
// jref GDShadowClones owner clones history
// jprivate GDShadowClones trim_1
GDShadowClones__sinit: i64 = 0;
GDShadowClones__clinit :: proc() -> i64 {
    if GDShadowClones__sinit != 0 { return jr_classInitAgain(GDShadowClones__sinit, "org.allbinary.game.canvas.GDShadowClones"); }
    GDShadowClones__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDShadowClones__sinit = 2; }
    return 0;
}
GDShadowClones__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    GDShadowClones__uset_clones(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDShadowClones__uset_history(this, ArrayList__new_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
GDShadowClones__init_1 :: proc(this: i64, p_owner: i64) -> i64 {
    l_owner: i64 = p_owner;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDShadowClones__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
        GDShadowClones__uset_owner(this, l_owner);
        jr_tpop(jfm);
    return 0;
}
GDShadowClones__new_1 :: proc(p_owner: i64) -> i64 {
    if GDShadowClones__sinit != 1 { GDShadowClones__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDShadowClones, jsize_GDShadowClones);
    GDShadowClones__init_1(this, p_owner);
    if jexc != 0 { return 0; }
    return this;
}
GDShadowClones__m_trim_1 :: proc(this: i64, p_count: i64) -> i64 {
    l_count: i64 = p_count;
    jfm := jr_enter();
    jbody: {
        for jr_tv(jt(jb((jx(jm_size_0(GDShadowClones__uget_clones(this))) or_break jbody) > l_count)), jfm) {
            l_clone: i64 = jr_own(jm_removeAt_1(GDShadowClones__uget_clones(this), ji((jx(jm_size_0(GDShadowClones__uget_clones(this))) or_break jbody) - 1))); defer jr_ldrop(&l_clone);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1((jx(jgetf_linkedGDGameLayerList(GDShadowClones__uget_owner(this))) or_break jbody), l_clone);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_remove_1((jx(jgetf_linkedGDGameLayerList(l_clone)) or_break jbody), GDShadowClones__uget_owner(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jnot((jx(jm_isDestroyed_0(l_clone)) or_break jbody))), jfm) {
                jm_setDestroyed_1(l_clone, 1);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDShadowClones__m_expired_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jnot((jx(jm_isDestroyed_0(GDShadowClones__uget_owner(this))) or_break jbody))), jfm) {
            { return 0; }
        }
        jm_trim_1(this, 0);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return 1; }
    }
    return 0;
}
GDShadowClones__s_scale_5 :: proc(p_value: i64, p_end: i64, p_ratio: i64, p_copyScale: i64, p_copyFlip: i64) -> i64 {
    if GDShadowClones__sinit != 1 { GDShadowClones__clinit(); if jexc != 0 { return 0; } }
    l_value: i64 = p_value;
    l_end: i64 = p_end;
    l_ratio: i64 = p_ratio;
    l_copyScale: i64 = p_copyScale;
    l_copyFlip: i64 = p_copyFlip;
    jfm := jr_enter();
        l_magnitude: i64 = (jd(jf(jd(jf(jr_dabs(l_value)) * jf((jd(jf(jd(1.0)) - jf(l_ratio)))))) + jf(jd(jf(l_end) * jf(l_ratio)))) if jt(jb(jf(l_end) != jf(jd(1.0)))) else (jr_dabs(l_value) if jt(l_copyScale) else jd(1.0)));
        jr_tpop(jfm);
        { return jr_tv(jd2f(((jd(-jf(l_magnitude)) if jt(jb(jt(l_copyFlip) && jt(jb(jf(l_value) < jf(jd(0.0)))))) else l_magnitude))), jfm); }
    return 0;
}
GDShadowClones__m_animate_14 :: proc(this: i64, p_state: i64, p_factory: i64, p_count: i64, p_gap: i64, p_start: i64, p_end: i64, p_targetScale: i64, p_scaleX: i64, p_scaleY: i64, p_angle: i64, p_animation: i64, p_frame: i64, p_horizontal: i64, p_vertical: i64) -> i64 {
    l_state: i64 = p_state;
    l_factory: i64 = p_factory;
    l_count: i64 = p_count;
    l_gap: i64 = p_gap;
    l_start: i64 = p_start;
    l_end: i64 = p_end;
    l_targetScale: i64 = p_targetScale;
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
    l_angle: i64 = p_angle;
    l_animation: i64 = p_animation;
    l_frame: i64 = p_frame;
    l_horizontal: i64 = p_horizontal;
    l_vertical: i64 = p_vertical;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jt(jb(l_count < 0)) || jt(jb(l_gap < 0)))) || jt(jb(jlmul(l_count, jr_lmax(l_gap, 1)) >= Integer__sget_MAX_VALUE())))), jfm) {
            jthrow(IllegalArgumentException__new_1(jr_str("Invalid shadow history size")));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
        }
        l_source: i64 = jr_own(jgetf_gdObject(GDShadowClones__uget_owner(this))); defer jr_ldrop(&l_source);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = ji(ji(l_count * l_gap) + 1);
        jr_tpop(jfm);
        if jr_tv(jt(jb((jx(jm_size_0(GDShadowClones__uget_history(this))) or_break jbody) != l_size)), jfm) {
            jm_clear_0(GDShadowClones__uget_history(this));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            GDShadowClones__uset_head(this, 0);
            jr_tpop(jfm);
            if true {
                l_i: i64 = 0; jr_tpop(jfm);
                jfirst_2 := true;
                for {
                    if !jfirst_2 {
                        l_i = ji(l_i + 1); jr_tpop(jfm);
                    }
                    jfirst_2 = false;
                    if !jr_tv(jt(jb(l_i < l_size)), jfm) { break; }
                l_initial: i64 = jr_own(Pose__new_0()); defer jr_ldrop(&l_initial);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_read_1(l_initial, GDShadowClones__uget_owner(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1(GDShadowClones__uget_history(this), l_initial);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                }
            }
        }
        jm_read_1((jx(jm_get_1(GDShadowClones__uget_history(this), GDShadowClones__uget_head(this))) or_break jbody), GDShadowClones__uget_owner(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_trim_1(this, l_count);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_lastOpacity: i64 = jr_dmax(l_end, jd(jf((jd(jf(l_start) - jf(l_end)))) / jf(jl2d((ji(l_count + 1))))));
        jr_tpop(jfm);
        l_lastScale: i64 = jr_dmax(l_targetScale, jd(jf(jd(1.0)) / jf(jl2d((ji(l_count + 1))))));
        jr_tpop(jfm);
        if true {
            l_i: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_i = ji(l_i + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_i < l_count)), jfm) { break; }
            l_pose: i64 = jr_own(jm_get_1(GDShadowClones__uget_history(this), (jx(jirem((ji(ji(GDShadowClones__uget_head(this) + l_size) - ji((ji(l_i + 1)) * l_gap))), l_size)) or_break jbody))); defer jr_ldrop(&l_pose);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jt(jb((jx(jm_size_0(GDShadowClones__uget_clones(this))) or_break jbody) == l_i)) || jt((jx(jm_isDestroyed_0((jx(jm_get_1(GDShadowClones__uget_clones(this), l_i)) or_break jbody))) or_break jbody)))), jfm) {
                l_next: i64 = jr_own(jm_create_4(l_factory, l_state, jgetf_x(l_pose), jgetf_y(l_pose), (jx(jgetf_gdLayerName(l_source)) or_break jbody))); defer jr_ldrop(&l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb((jx(jm_size_0(GDShadowClones__uget_clones(this))) or_break jbody) == l_i)), jfm) {
                    jm_add_1(GDShadowClones__uget_clones(this), l_next);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jm_remove_1((jx(jgetf_linkedGDGameLayerList(GDShadowClones__uget_owner(this))) or_break jbody), (jx(jm_set_2(GDShadowClones__uget_clones(this), l_i, l_next)) or_break jbody));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(GDShadowClones__uget_owner(this))) or_break jbody), l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_add_1((jx(jgetf_linkedGDGameLayerList(l_next)) or_break jbody), GDShadowClones__uget_owner(this));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jsetf_zOrder(jgetf_gdObject(l_next), ji((jx(jgetf_zOrder(l_source)) or_break jbody) - 1));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_moveDXYZ_3(l_next, 0, 0, ji((jx(jgetf_zOrder(jgetf_gdObject(l_next))) or_break jbody) - (jx(jm_getZP_0(l_next)) or_break jbody)));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_updateDepth_1(l_state, l_next);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            l_clone: i64 = jr_own(jm_get_1(GDShadowClones__uget_clones(this), l_i)); defer jr_ldrop(&l_clone);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_anyType: i64 = jr_own(jgetf_gdObject(l_clone)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_ratio: i64 = jd(jf((jd(jf(jl2d(l_i)) + jf(jd(1.0))))) / jf(jl2d(l_count)));
            jr_tpop(jfm);
            jm_setPosition_3(l_clone, jgetf_x(l_pose), jgetf_y(l_pose), (jx(jgetf_zOrder(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_opacity(l_anyType, jd2f((jd(jf((jx(jgetf_opacity(l_source)) or_break jbody)) * jf((jd(jf(jd(jf(l_start) * jf((jd(jf(jd(1.0)) - jf(l_ratio)))))) + jf(jd(jf(l_lastOpacity) * jf(l_ratio))))))))));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleX(l_anyType, (jx(GDShadowClones__s_scale_5((jx(jgetf_scaleX(l_pose)) or_break jbody), l_lastScale, l_ratio, l_scaleX, l_horizontal)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jsetf_scaleY(l_anyType, (jx(GDShadowClones__s_scale_5((jx(jgetf_scaleY(l_pose)) or_break jbody), l_lastScale, l_ratio, l_scaleY, l_vertical)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(l_angle), jfm) {
                jm_setAngle_2(l_anyType, (jx(jgetf_angle(l_pose)) or_break jbody), l_clone);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(jb(jt(l_animation) && jt((jx(jm_setAnimationByIndex_1(l_anyType, (jx(jgetf_animation(l_pose)) or_break jbody))) or_break jbody)))), jfm) {
                jm_resetAnimation_0(l_clone);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            if jr_tv(jt(l_frame), jfm) {
                jm_pauseAnimation_0(l_clone);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_changeFrame_1(l_clone, (jx(jgetf_frame(l_pose)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
            }
            jm_updateGDObject_1(l_clone, 0);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
        GDShadowClones__uset_head(this, (jx(jirem((ji(GDShadowClones__uget_head(this) + 1)), l_size)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}

// jclass Pose extends Object
// jfield Pose x y angle scaleX scaleY animation frame
// jouter Pose GDShadowClones
Pose__sinit: i64 = 0;
Pose__clinit :: proc() -> i64 {
    if Pose__sinit != 0 { return jr_classInitAgain(Pose__sinit, "org.allbinary.game.canvas.GDShadowClones$Pose"); }
    Pose__sinit = 1;
    Object__clinit();
    if jexc != 0 { Pose__sinit = 2; }
    return 0;
}
Pose__initFields :: proc(this: i64) -> i64 {
    return 0;
}
Pose__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return Pose__initFields(this);
}
Pose__new_0 :: proc() -> i64 {
    if Pose__sinit != 1 { Pose__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_Pose, jsize_Pose);
    Pose__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
Pose__m_read_1 :: proc(this: i64, p_owner: i64) -> i64 {
    l_owner: i64 = p_owner;
    jfm := jr_enter();
    jbody: {
            l_anyType: i64 = jr_own(jgetf_gdObject(l_owner)); defer jr_ldrop(&l_anyType);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            Pose__uset_x(this, (jx(jm_X_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_y(this, (jx(jm_Y_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_angle(this, (jx(jm_Angle_0(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_scaleX(this, (jx(jgetf_scaleX(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_scaleY(this, (jx(jgetf_scaleY(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_animation(this, (jx(jgetf_animation(l_anyType)) or_break jbody));
            jr_tpop(jfm);
            Pose__uset_frame(this, (jx(jm_getFrame_0((jx(jm_getIndexedAnimationInterface_0(l_owner)) or_break jbody))) or_break jbody));
            jr_tpop(jfm);
    }
    return 0;
}

