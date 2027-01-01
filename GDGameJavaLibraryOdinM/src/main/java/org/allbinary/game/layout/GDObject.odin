/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *   
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.layout
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.GDWorldImage
// jimport org.allbinary.game.layer.behavior.GDBehavior
// jimport org.allbinary.game.layer.behavior.GDBehaviorUtil
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.GraphicsStrings
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.string.CommonSeps
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.math.NoDecimalTrigTable
// jimport org.allbinary.math.PositionStrings
// jimport org.allbinary.string.CommonLabels

// jclass GDObject extends Object
// jfield GDObject logUtil noDecimalTrigTable initialVariables name type behaviorArray isBehaviorEnabledArray hasBehaviorArray offsetBehavior xP yP zOrder placementDepthBase gdLayerName sharedFrame rotationP rotationZP angleP movement_angle scaleX scaleY initScaleX initScaleY customScale maskAnchorX maskAnchorY animation video turrets timeScale animationMixingDuration opacity basicColor widthAtInitialScale heightAtInitialScale width height halfWidth halfHeight updateSinceSetAngle forceAngle remainderX remainderY centeredParts animationParts orbitSurface boxOriginX boxOriginY centerAtOrigin offsetX offsetY
// jref GDObject logUtil noDecimalTrigTable initialVariables name type behaviorArray isBehaviorEnabledArray hasBehaviorArray offsetBehavior gdLayerName sharedFrame video turrets basicColor centeredParts animationParts
GDObject__sinit: i64 = 0;
GDObject__sv_NO_SHARED_FRAME: i64 = 0;
GDObject__sget_NO_SHARED_FRAME :: proc() -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObject__sv_NO_SHARED_FRAME); }
GDObject__sset_NO_SHARED_FRAME :: proc(v: i64) -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObject__sv_NO_SHARED_FRAME, v); return v; }
GDObject__sv_NO_TURRETS: i64 = 0;
GDObject__sget_NO_TURRETS :: proc() -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObject__sv_NO_TURRETS); }
GDObject__sset_NO_TURRETS :: proc(v: i64) -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObject__sv_NO_TURRETS, v); return v; }
GDObject__sv_NO_PARTS: i64 = 0;
GDObject__sget_NO_PARTS :: proc() -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObject__sv_NO_PARTS); }
GDObject__sset_NO_PARTS :: proc(v: i64) -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObject__sv_NO_PARTS, v); return v; }
GDObject__sv_NO_ANIMATION_PARTS: i64 = 0;
GDObject__sget_NO_ANIMATION_PARTS :: proc() -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } return jr_hold(GDObject__sv_NO_ANIMATION_PARTS); }
GDObject__sset_NO_ANIMATION_PARTS :: proc(v: i64) -> i64 { if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } } jr_sset(&GDObject__sv_NO_ANIMATION_PARTS, v); return v; }
GDObject__clinit :: proc() -> i64 {
    if GDObject__sinit != 0 { return jr_classInitAgain(GDObject__sinit, "org.allbinary.game.layout.GDObject"); }
    GDObject__sinit = 1;
    Object__clinit();
    jfm := jr_enter();
    jr_sset(&GDObject__sv_NO_SHARED_FRAME, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDObject__sv_NO_TURRETS, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDObject__sv_NO_PARTS, jr_newArrayR(0));
    jr_tpop(jfm);
    jr_sset(&GDObject__sv_NO_ANIMATION_PARTS, jr_newArrayR(0));
    jr_tpop(jfm);
    if jexc != 0 { GDObject__sinit = 2; }
    return 0;
}
GDObject__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    GDObject__uset_logUtil(this, LogUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_noDecimalTrigTable(this, NoDecimalTrigTable__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_initialVariables(this, GDInitialVariables__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_behaviorArray(this, jr_newArrayR(jgetf_MAX(GDBehaviorUtil__s_getInstance_0())));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_isBehaviorEnabledArray(this, jr_newArray(10));
    jr_tpop(jfm);
    GDObject__uset_hasBehaviorArray(this, jr_newArray(10));
    jr_tpop(jfm);
    GDObject__uset_gdLayerName(this, jr_str(""));
    jr_tpop(jfm);
    GDObject__uset_sharedFrame(this, GDObject__sget_NO_SHARED_FRAME());
    jr_tpop(jfm);
    GDObject__uset_scaleX(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_scaleY(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_initScaleX(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_initScaleY(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_customScale(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_video(this, GDVideoTimeline__sget_EMPTY());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_turrets(this, GDObject__sget_NO_TURRETS());
    jr_tpop(jfm);
    GDObject__uset_timeScale(this, jd(1.0));
    jr_tpop(jfm);
    GDObject__uset_opacity(this, jd(255.0));
    jr_tpop(jfm);
    GDObject__uset_basicColor(this, jgetf_NULL_COLOR(BasicColorFactory__s_getInstance_0()));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_forceAngle(this, 0);
    jr_tpop(jfm);
    GDObject__uset_centeredParts(this, GDObject__sget_NO_PARTS());
    jr_tpop(jfm);
    GDObject__uset_animationParts(this, GDObject__sget_NO_ANIMATION_PARTS());
    jr_tpop(jfm);
    GDObject__uset_offsetX(this, jm_getInverseScale_0((jx(GDConfig__s_getInstance_0()) or_break jbody)));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    GDObject__uset_offsetY(this, jd(1.00));
    jr_tpop(jfm);
    }
    return 0;
}
GDObject__m_configureTurret_7 :: proc(this: i64, p_name: i64, p_minimum: i64, p_maximum: i64, p_speedMax: i64, p_acceleration: i64, p_deceleration: i64, p_rotate: i64) -> i64 {
    l_name: i64 = p_name;
    l_minimum: i64 = p_minimum;
    l_maximum: i64 = p_maximum;
    l_speedMax: i64 = p_speedMax;
    l_acceleration: i64 = p_acceleration;
    l_deceleration: i64 = p_deceleration;
    l_rotate: i64 = p_rotate;
    jfm := jr_enter();
    jbody: {
        l_configured: i64 = jr_own(jr_newArrayR(ji(jr_alen(GDObject__uget_turrets(this)) + 1))); defer jr_ldrop(&l_configured);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_arraycopy(GDObject__uget_turrets(this), 0, l_configured, 0, (jx(jr_alen(GDObject__uget_turrets(this))) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jr_aset(l_configured, (jx(jr_alen(GDObject__uget_turrets(this))) or_break jbody), (jx(GDTurret__new_7(l_name, l_minimum, l_maximum, l_speedMax, l_acceleration, l_deceleration, l_rotate)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDObject__uset_turrets(this, l_configured);
        jr_tpop(jfm);
    }
    return 0;
}
GDObject__m_turret_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
    jfm := jr_enter();
    jbody: {
        if true {
            jiterable_1 := jr_own(GDObject__uget_turrets(this)); defer jr_ldrop(&jiterable_1); jr_tpop(jfm);
            jindex_1: i64 = 0;
            for jindex_1 < jr_alen(jiterable_1) {
                l_turret: i64 = jr_own(jr_aget(jiterable_1, jindex_1)); defer jr_ldrop(&l_turret); jr_tpop(jfm);
                jindex_1 += 1;
            if jr_tv(jt((jx(jm_equals_1((jx(jgetf_name(l_turret)) or_break jbody), l_name)) or_break jbody)), jfm) {
                { return jr_ret(l_turret, jfm); }
            }
            }
        }
        if jexc != 0 { return 0; }
        jthrow(IllegalArgumentException__new_1(jr_concat(jr_str("Unknown turret "), l_name)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDObject__m_configureClip_5 :: proc(this: i64, p_frames: i64, p_strip: i64, p_rate: i64, p_loop: i64, p_volume: i64) -> i64 {
    l_frames: i64 = p_frames;
    l_strip: i64 = p_strip;
    l_rate: i64 = p_rate;
    l_loop: i64 = p_loop;
    l_volume: i64 = p_volume;
    jfm := jr_enter();
    jbody: {
        GDObject__uset_video(this, (jx(GDVideoTimeline__new_5(l_frames, l_strip, l_rate, l_loop, l_volume)) or_break jbody));
        jr_tpop(jfm);
    }
    return 0;
}
GDObject__init_4 :: proc(this: i64, p_width: i64, p_height: i64, p_name: i64, p_type: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    l_name: i64 = p_name;
    l_type: i64 = p_type;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDObject__initFields(this);
    if jexc != 0 { return 0; }
    jfm := jr_enter();
    jbody: {
        GDObject__uset_name(this, l_name);
        jr_tpop(jfm);
        GDObject__uset_type(this, l_type);
        jr_tpop(jfm);
        jm_updateSize_2(this, l_width, l_height);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = jr_own(OpenGLFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_openGLFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)) || jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)))), jfm) {
            GDObject__uset_offsetBehavior(this, (jx(BaseOffsetBehavior__s_getInstance_0()) or_break jbody));
            jr_tpop(jfm);
        } else {
            GDObject__uset_offsetBehavior(this, (jx(OffsetBehavior__s_getInstance_0()) or_break jbody));
            jr_tpop(jfm);
        }
    }
    return 0;
}
GDObject__new_4 :: proc(p_width: i64, p_height: i64, p_name: i64, p_type: i64) -> i64 {
    if GDObject__sinit != 1 { GDObject__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDObject, jsize_GDObject);
    GDObject__init_4(this, p_width, p_height, p_name, p_type);
    if jexc != 0 { return 0; }
    return this;
}
GDObject__m_set_4 :: proc(this: i64, p_unknown: i64, p_x: i64, p_y: i64, p_zOrder: i64) -> i64 {
    l_unknown: i64 = p_unknown;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_zOrder: i64 = p_zOrder;
    jfm := jr_enter();
        jm_set_b_4(this, l_unknown, jr_d2i(l_x), jr_d2i(l_y), l_zOrder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_set_b_4 :: proc(this: i64, p_unknown: i64, p_x: i64, p_y: i64, p_zOrder: i64) -> i64 {
    l_unknown: i64 = p_unknown;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_zOrder: i64 = p_zOrder;
    jfm := jr_enter();
        GDObject__uset_xP(this, l_x);
        jr_tpop(jfm);
        GDObject__uset_yP(this, l_y);
        jr_tpop(jfm);
        GDObject__uset_remainderX(this, jd(0.0));
        jr_tpop(jfm);
        GDObject__uset_remainderY(this, jd(0.0));
        jr_tpop(jfm);
        GDObject__uset_zOrder(this, l_zOrder);
        jr_tpop(jfm);
        GDObject__uset_placementDepthBase(this, 0);
        jr_tpop(jfm);
    return 0;
}
GDObject__m_updateScale_2 :: proc(this: i64, p_scaleX: i64, p_scaleY: i64) -> i64 {
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
    jfm := jr_enter();
        GDObject__uset_initScaleX(this, l_scaleX);
        jr_tpop(jfm);
        GDObject__uset_initScaleY(this, l_scaleY);
        jr_tpop(jfm);
        jm_updateSize_2(this, jr_d2i((jd2f(jd(jf(jd2f(jl2d(GDObject__uget_width(this)))) * jf(l_scaleX))))), jr_d2i((jd2f(jd(jf(jd2f(jl2d(GDObject__uget_height(this)))) * jf(l_scaleY))))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_updateSize_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
    jfm := jr_enter();
        GDObject__uset_width(this, l_width);
        jr_tpop(jfm);
        GDObject__uset_height(this, l_height);
        jr_tpop(jfm);
        GDObject__uset_halfWidth(this, jidiv(l_width, 2));
        jr_tpop(jfm);
        GDObject__uset_halfHeight(this, jidiv(l_height, 2));
        jr_tpop(jfm);
    return 0;
}
GDObject__m_hasEffect_1 :: proc(this: i64, p_name: i64) -> i64 {
    l_name: i64 = p_name;
        { return 0; }
    return 0;
}
GDObject__m_usesMultipleDirections_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDObject__m_Direction_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_directionOrAngle_0(this), jfm); }
    return 0;
}
GDObject__m_Animation_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_animation(this), jfm); }
    return 0;
}
GDObject__m_directionOrAngle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_angle: i64 = jm_Angle_0(this);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt((jx(jm_usesMultipleDirections_0(this)) or_break jbody)), jfm) {
            l_normalized: i64 = jirem((ji((jirem(l_angle, 360)) + 360)), 360);
            jr_tpop(jfm);
            { return jr_tv(jirem((jidiv((ji(l_normalized + 22)), 45)), 8), jfm); }
        }
        { return jr_tv(l_angle, jfm); }
    }
    return 0;
}
GDObject__m_ForceAngle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_forceAngle(this), jfm); }
    return 0;
}
GDObject__m_animationFrameCount_0 :: proc(this: i64) -> i64 {
        { return 0; }
    return 0;
}
GDObject__m_setAnimationByIndex_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_setAnimation_1(this, (jx(jm_getAnimationFromIndex_1(this, l_index)) or_break jbody)), jfm); }
    }
    return 0;
}
GDObject__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        { return jr_ret(jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()), jfm); }
    return 0;
}
GDObject__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -> i64 {
    l_animationName: i64 = p_animationName;
    jfm := jr_enter();
        jthrow(RuntimeException__new_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_setAnimation_1 :: proc(this: i64, p_animationName: i64) -> i64 {
    l_animationName: i64 = p_animationName;
        { return 0; }
    return 0;
}
GDObject__m_Width_1 :: proc(this: i64, p_graphicsCanBeNull: i64) -> i64 {
    l_graphicsCanBeNull: i64 = p_graphicsCanBeNull;
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_width(this), jfm); }
    return 0;
}
GDObject__m_Height_1 :: proc(this: i64, p_graphicsCanBeNull: i64) -> i64 {
    l_graphicsCanBeNull: i64 = p_graphicsCanBeNull;
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_height(this), jfm); }
    return 0;
}
GDObject__m_addX_1 :: proc(this: i64, p_change: i64) -> i64 {
    l_change: i64 = p_change;
    jfm := jr_enter();
        GDObject__uset_remainderX(this, jd(jf(GDObject__uget_remainderX(this)) + jf(l_change)));
        jr_tpop(jfm);
        l_delta: i64 = ji(Math__s_round_1(GDObject__uget_remainderX(this)));
        jr_tpop(jfm);
        GDObject__uset_remainderX(this, jd(jf(GDObject__uget_remainderX(this)) - jf(jl2d(l_delta))));
        jr_tpop(jfm);
        GDObject__uset_xP(this, ji(GDObject__uget_xP(this) + l_delta));
        jr_tpop(jfm);
    return 0;
}
GDObject__m_setX_1 :: proc(this: i64, p_x: i64) -> i64 {
    l_x: i64 = p_x;
    jfm := jr_enter();
        jm_setX_b_1(this, jr_d2i(l_x));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_setX_b_1 :: proc(this: i64, p_x: i64) -> i64 {
    l_x: i64 = p_x;
    jfm := jr_enter();
        GDObject__uset_xP(this, l_x);
        jr_tpop(jfm);
    return 0;
}
GDObject__m_addY_1 :: proc(this: i64, p_change: i64) -> i64 {
    l_change: i64 = p_change;
    jfm := jr_enter();
        GDObject__uset_remainderY(this, jd(jf(GDObject__uget_remainderY(this)) + jf(l_change)));
        jr_tpop(jfm);
        l_delta: i64 = ji(Math__s_round_1(GDObject__uget_remainderY(this)));
        jr_tpop(jfm);
        GDObject__uset_remainderY(this, jd(jf(GDObject__uget_remainderY(this)) - jf(jl2d(l_delta))));
        jr_tpop(jfm);
        GDObject__uset_yP(this, ji(GDObject__uget_yP(this) + l_delta));
        jr_tpop(jfm);
    return 0;
}
GDObject__m_setY_1 :: proc(this: i64, p_y: i64) -> i64 {
    l_y: i64 = p_y;
    jfm := jr_enter();
        jm_setY_b_1(this, jr_d2i(l_y));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_setY_b_1 :: proc(this: i64, p_y: i64) -> i64 {
    l_y: i64 = p_y;
    jfm := jr_enter();
        GDObject__uset_yP(this, l_y);
        jr_tpop(jfm);
    return 0;
}
GDObject__m_X_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_xP(this), jfm); }
    return 0;
}
GDObject__m_Y_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_yP(this), jfm); }
    return 0;
}
GDObject__m_AngleToObject_1 :: proc(this: i64, p_other: i64) -> i64 {
    l_other: i64 = p_other;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_AngleToPosition_2(this, (jx(jm_CenterX_0(l_other)) or_break jbody), (jx(jm_CenterY_0(l_other)) or_break jbody)), jfm); }
    }
    return 0;
}
GDObject__m_AngleToPosition_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(ji(Math__s_round_1(Math__s_toDegrees_1(Math__s_atan2_2(jl2d(ji(l_y - (jx(jm_CenterY_0(this)) or_break jbody))), jl2d(ji(l_x - jm_CenterX_0(this))))))), jfm); }
    }
    return 0;
}
GDObject__m_BoundingBoxLeft_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_X_0(this), jfm); }
    return 0;
}
GDObject__m_BoundingBoxBottom_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_Y2_0(this), jfm); }
    return 0;
}
GDObject__m_BoundingBoxTop_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_Y_0(this), jfm); }
    return 0;
}
GDObject__m_XFromAngleAndDistance_2 :: proc(this: i64, p_degrees: i64, p_distance: i64) -> i64 {
    l_degrees: i64 = p_degrees;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
        { return jr_tv(jd(jf(jl2d(jm_CenterX_0(this))) + jf(jd(jf(l_distance) * jf(Math__s_cos_1(Math__s_toRadians_1(l_degrees)))))), jfm); }
    return 0;
}
GDObject__m_YFromAngleAndDistance_2 :: proc(this: i64, p_degrees: i64, p_distance: i64) -> i64 {
    l_degrees: i64 = p_degrees;
    l_distance: i64 = p_distance;
    jfm := jr_enter();
        { return jr_tv(jd(jf(jl2d(jm_CenterY_0(this))) + jf(jd(jf(l_distance) * jf(Math__s_sin_1(Math__s_toRadians_1(l_degrees)))))), jfm); }
    return 0;
}
GDObject__m_BoundingBoxCenterX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CenterX_0(this), jfm); }
    return 0;
}
GDObject__m_BoundingBoxCenterY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_CenterY_0(this), jfm); }
    return 0;
}
GDObject__m_BoundingBoxRight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_X2_0(this), jfm); }
    return 0;
}
GDObject__m_ScaleX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_scaleX(this), jfm); }
    return 0;
}
GDObject__m_ScaleY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_scaleY(this), jfm); }
    return 0;
}
GDObject__m_collisionParts_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret((jr_aget(GDObject__uget_animationParts(this), GDObject__uget_animation(this)) if jt(jb(jt(jb(GDObject__uget_animation(this) >= 0)) && jt(jb(GDObject__uget_animation(this) < jr_alen(GDObject__uget_animationParts(this)))))) else GDObject__uget_centeredParts(this)), jfm); }
    return 0;
}
GDObject__m_intersectsCenteredParts_1 :: proc(this: i64, p_box: i64) -> i64 {
    l_box: i64 = p_box;
    jfm := jr_enter();
    jbody: {
        if jr_tv(jt(jb(jt(jb(jf(GDObject__uget_scaleX(this)) == jf(jd(0.0)))) || jt(jb(jf(GDObject__uget_scaleY(this)) == jf(jd(0.0)))))), jfm) {
            { return 0; }
        }
        l_cx: i64 = jd(jf((jd(jf(jd(jf(jd(jf(jl2d(jm_X_0(l_box))) + jf(jd(jf(jl2d(jgetf_width(l_box))) * jf(jd(0.5)))))) - jf(jd(jf(jgetf_boxOriginX(l_box)) * jf(jr_dabs((jx(jgetf_scaleX(l_box)) or_break jbody))))))) - jf(jl2d(jm_X_0(this)))))) / jf(GDObject__uget_scaleX(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cy: i64 = jd(jf((jd(jf(jd(jf(jd(jf(jl2d(jm_Y_0(l_box))) + jf(jd(jf(jl2d(jgetf_height(l_box))) * jf(jd(0.5)))))) - jf(jd(jf(jgetf_boxOriginY(l_box)) * jf(jr_dabs((jx(jgetf_scaleY(l_box)) or_break jbody))))))) - jf(jl2d(jm_Y_0(this)))))) / jf(GDObject__uget_scaleY(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_halfWidth: i64 = jr_dabs(jd(jf(jd(jf(jl2d(jgetf_width(l_box))) * jf(jd(0.5)))) / jf(GDObject__uget_scaleX(this))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_halfHeight: i64 = jr_dabs(jd(jf(jd(jf(jl2d(jgetf_height(l_box))) * jf(jd(0.5)))) / jf(GDObject__uget_scaleY(this))));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            jiterable_2 := jr_own((jx(jm_collisionParts_0(this)) or_break jbody)); defer jr_ldrop(&jiterable_2); jr_tpop(jfm);
            jindex_2: i64 = 0;
            for jindex_2 < jr_alen(jiterable_2) {
                l_vertices: i64 = jr_own(jr_aget(jiterable_2, jindex_2)); defer jr_ldrop(&l_vertices); jr_tpop(jfm);
                jindex_2 += 1;
            l_separated: i64 = 0;
            if true {
                l_edge: i64 = (-4); jr_tpop(jfm);
                jfirst_3 := true;
                for {
                    if !jfirst_3 {
                        l_edge = ji(l_edge + 2); jr_tpop(jfm);
                    }
                    jfirst_3 = false;
                    if !jr_tv(jt(jb(l_edge < (jx(jr_alen(l_vertices)) or_break jbody))), jfm) { break; }
                l_next: i64 = (0 if jt(jb(ji(l_edge + 2) == jr_alen(l_vertices))) else ji(l_edge + 2));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_nx: i64 = (jl2d(((1 if jt(jb(l_edge == (-4))) else 0))) if jt(jb(l_edge < 0)) else jd(jf(jr_aget(l_vertices, ji(l_next + 1))) - jf(jr_aget(l_vertices, ji(l_edge + 1)))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_ny: i64 = (jl2d(((1 if jt(jb(l_edge == (-2))) else 0))) if jt(jb(l_edge < 0)) else jd(jf(jr_aget(l_vertices, l_edge)) - jf(jr_aget(l_vertices, l_next))));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(jt(jb(jf(l_nx) == jf(jd(0.0)))) && jt(jb(jf(l_ny) == jf(jd(0.0)))))), jfm) {
                    { continue; }
                }
                l_radius: i64 = jd(jf(jd(jf(l_halfWidth) * jf(jr_dabs(l_nx)))) + jf(jd(jf(l_halfHeight) * jf(jr_dabs(l_ny)))));
                jr_tpop(jfm);
                l_min: i64 = Double__sget_POSITIVE_INFINITY();
                jr_tpop(jfm);
                l_max: i64 = Double__sget_NEGATIVE_INFINITY();
                jr_tpop(jfm);
                if true {
                    l_point: i64 = 0; jr_tpop(jfm);
                    jfirst_4 := true;
                    for {
                        if !jfirst_4 {
                            l_point = ji(l_point + 2); jr_tpop(jfm);
                        }
                        jfirst_4 = false;
                        if !jr_tv(jt(jb(l_point < (jx(jr_alen(l_vertices)) or_break jbody))), jfm) { break; }
                    l_distance: i64 = jd(jf(jd(jf((jd(jf(jr_aget(l_vertices, l_point)) - jf(l_cx)))) * jf(l_nx))) + jf(jd(jf((jd(jf(jr_aget(l_vertices, ji(l_point + 1))) - jf(l_cy)))) * jf(l_ny))));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    l_min = jr_dmin(l_min, l_distance);
                    jr_tpop(jfm);
                    l_max = jr_dmax(l_max, l_distance);
                    jr_tpop(jfm);
                    }
                }
                if jr_tv(jt(jb(jt(jb(jf(l_min) > jf(l_radius))) || jt(jb(jf(l_max) < jf(jd(-jf(l_radius))))))), jfm) {
                    l_separated = 1;
                    jr_tpop(jfm);
                    { break; }
                }
                }
            }
            if jr_tv(jt(jnot(l_separated)), jfm) {
                { return 1; }
            }
            }
        }
        if jexc != 0 { return 0; }
        { return 0; }
    }
    return 0;
}
GDObject__m_rotateAboutOrigin_2 :: proc(this: i64, p_originX: i64, p_originY: i64) -> i64 {
    l_originX: i64 = p_originX;
    l_originY: i64 = p_originY;
    jfm := jr_enter();
        GDObject__uset_centerAtOrigin(this, 1);
        jr_tpop(jfm);
        l_radians: i64 = Math__s_toRadians_1(jl2d(jm_Angle_0(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_cosine: i64 = Math__s_cos_1(l_radians);
        jr_tpop(jfm);
        l_sine: i64 = Math__s_sin_1(l_radians);
        jr_tpop(jfm);
        l_x: i64 = jd(jf(jd(jf(jl2d(GDObject__uget_width(this))) * jf(jd(0.5)))) - jf(l_originX));
        jr_tpop(jfm);
        l_y: i64 = jd(jf(jd(jf(jl2d(GDObject__uget_height(this))) * jf(jd(0.5)))) - jf(l_originY));
        jr_tpop(jfm);
        GDObject__uset_boxOriginX(this, jd(jf(jd(jf(jl2d(GDObject__uget_width(this))) * jf(jd(0.5)))) - jf((jd(jf(jd(jf(l_x) * jf(l_cosine))) - jf(jd(jf(l_y) * jf(l_sine))))))));
        jr_tpop(jfm);
        GDObject__uset_boxOriginY(this, jd(jf(jd(jf(jl2d(GDObject__uget_height(this))) * jf(jd(0.5)))) - jf((jd(jf(jd(jf(l_x) * jf(l_sine))) + jf(jd(jf(l_y) * jf(l_cosine))))))));
        jr_tpop(jfm);
    return 0;
}
GDObject__m_CenterX_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv((jm_X_0(this) if jt(GDObject__uget_centerAtOrigin(this)) else ji(ji(jm_X_0(this) + jidiv(GDObject__uget_width(this), 2)) - jr_d2i((jd(jf(jl2d(GDObject__uget_width(this))) * jf(GDObject__uget_maskAnchorX(this))))))), jfm); }
    return 0;
}
GDObject__m_CenterY_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv((jm_Y_0(this) if jt(GDObject__uget_centerAtOrigin(this)) else ji(ji(jm_Y_0(this) + jidiv(GDObject__uget_height(this), 2)) - jr_d2i((jd(jf(jl2d(GDObject__uget_height(this))) * jf(GDObject__uget_maskAnchorY(this))))))), jfm); }
    return 0;
}
GDObject__m_X2_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(GDObject__uget_xP(this) + GDObject__uget_width(this)), jfm); }
    return 0;
}
GDObject__m_Y2_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(ji(GDObject__uget_yP(this) + GDObject__uget_height(this)), jfm); }
    return 0;
}
GDObject__m_PointX_1 :: proc(this: i64, p_point: i64) -> i64 {
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        l_adjustedAngle: i64 = GDObject__uget_angleP(this);
        jr_tpop(jfm);
        for jr_tv(jt(jb(l_adjustedAngle > 359)), jfm) {
            l_adjustedAngle = ji(l_adjustedAngle - 360);
            jr_tpop(jfm);
        }
        for jr_tv(jt(jb(l_adjustedAngle < 0)), jfm) {
            l_adjustedAngle = ji(l_adjustedAngle + 360);
            jr_tpop(jfm);
        }
        l_x: i64 = jidiv(ji((jlmul((jx(jm_cos_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle)) or_break jbody), (ji(ji(jm_getX_0(l_point) - GDObject__uget_halfWidth(this)) - (jidiv(GDObject__uget_halfWidth(this), 2))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_tv(jr_d2i((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_xP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_x))) * jf(GDObject__uget_offsetX(this))))))))) + jf(jd2f(jl2d(jm_PointX_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfWidth(this))))))))), jfm); }
    }
    return 0;
}
GDObject__m_PointY_1 :: proc(this: i64, p_point: i64) -> i64 {
    l_point: i64 = p_point;
    jfm := jr_enter();
    jbody: {
        l_adjustedAngle: i64 = GDObject__uget_angleP(this);
        jr_tpop(jfm);
        for jr_tv(jt(jb(l_adjustedAngle > 359)), jfm) {
            l_adjustedAngle = ji(l_adjustedAngle - 360);
            jr_tpop(jfm);
        }
        for jr_tv(jt(jb(l_adjustedAngle < 0)), jfm) {
            l_adjustedAngle = ji(l_adjustedAngle + 360);
            jr_tpop(jfm);
        }
        if jr_tv(jt(jb((jx(jm_getX_0(l_point)) or_break jbody) > GDObject__uget_halfWidth(this))), jfm) {
            l_y: i64 = jidiv(ji((jlmul((jx(jm_sin_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle)) or_break jbody), (ji(jm_getY_0(l_point) - (jidiv(GDObject__uget_halfHeight(this), 2))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jr_d2i((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_yP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_y))) * jf(GDObject__uget_offsetY(this))))))))) + jf(jd2f(jl2d(jm_PointY_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfHeight(this))))))))), jfm); }
        } else {
            l_y: i64 = jidiv(ji((jlmul((jx(jm_sin_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle)) or_break jbody), ji(0 - (ji(jm_getY_0(l_point) - (jidiv(GDObject__uget_halfHeight(this), 2)))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            { return jr_tv(jr_d2i((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_yP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_y))) * jf(GDObject__uget_offsetY(this))))))))) + jf(jd2f(jl2d(jm_PointY_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfHeight(this))))))))), jfm); }
        }
    }
    return 0;
}
GDObject__m_setAngle_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
    jfm := jr_enter();
        GDObject__uset_angleP(this, l_angle);
        jr_tpop(jfm);
    return 0;
}
GDObject__m_setAngle_2 :: proc(this: i64, p_angle: i64, p_gameLayer: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_gameLayer: i64 = p_gameLayer;
    jfm := jr_enter();
        GDObject__uset_updateSinceSetAngle(this, 0);
        jr_tpop(jfm);
        l_adjustedAngle: i64 = l_angle;
        for jr_tv(jt(jb(l_adjustedAngle > 359)), jfm) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle - 360));
            jr_tpop(jfm);
        }
        for jr_tv(jt(jb(l_adjustedAngle < 0)), jfm) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle + 360));
            jr_tpop(jfm);
        }
        l_change: i64 = jr_i16((ji(l_adjustedAngle - GDObject__uget_angleP(this))));
        jr_tpop(jfm);
        GDObject__uset_angleP(this, l_adjustedAngle);
        jr_tpop(jfm);
        jm_setRotation_1(l_gameLayer, l_change);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_Angle_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_angleP(this), jfm); }
    return 0;
}
GDObject__m_Angle_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(GDObject__uget_angleP(this), jfm); }
    return 0;
}
GDObject__m_Variable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDObject__m_Variable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
    jfm := jr_enter();
        { return jr_tv(l_value, jfm); }
    return 0;
}
GDObject__m_VariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDObject__m_VariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
    jfm := jr_enter();
        { return jr_tv(jr_alen(l_array), jfm); }
    return 0;
}
GDObject__m_ObjectName_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDObject__uget_name(this), jfm); }
    return 0;
}
GDObject__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDObject__m_getBehavior_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
    jfm := jr_enter();
        { return jr_ret(jr_aget(GDObject__uget_behaviorArray(this), l_index), jfm); }
    return 0;
}
GDObject__m_toShortString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_commonSeps: i64 = jr_own(CommonSeps__s_getInstance_0()); defer jr_ldrop(&l_commonSeps);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gdObjectStrings: i64 = jr_own(GDObjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdObjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_positionStrings: i64 = jr_own(PositionStrings__s_getInstance_0()); defer jr_ldrop(&l_positionStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_commonLabels: i64 = jr_own(CommonLabels__s_getInstance_0()); defer jr_ldrop(&l_commonLabels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stringBuilder: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuilder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0((jx(jm_appendint_1((jx(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_append_1((jx(jm_append_1((jx(jm_append_1(l_stringBuilder, (jx(jgetf_GDOBJECT(l_gdObjectStrings)) or_break jbody))) or_break jbody), (jx(jgetf_COLON(CommonSeps__s_getInstance_0())) or_break jbody))) or_break jbody), GDObject__uget_name(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_X_LABEL(l_positionStrings)) or_break jbody))) or_break jbody), GDObject__uget_xP(this)), (jx(jgetf_Y_LABEL(l_positionStrings)) or_break jbody))) or_break jbody), GDObject__uget_yP(this)), (jx(jgetf_WIDTH_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_width(this)), (jx(jgetf_HEIGHT_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_height(this))) or_break jbody)), jfm); }
    }
    return 0;
}
GDObject__m_toString_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_commonSeps: i64 = jr_own(CommonSeps__s_getInstance_0()); defer jr_ldrop(&l_commonSeps);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_graphicsStrings: i64 = jr_own(GraphicsStrings__s_getInstance_0()); defer jr_ldrop(&l_graphicsStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_positionStrings: i64 = jr_own(PositionStrings__s_getInstance_0()); defer jr_ldrop(&l_positionStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_commonLabels: i64 = jr_own(CommonLabels__s_getInstance_0()); defer jr_ldrop(&l_commonLabels);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gdObjectStrings: i64 = jr_own(GDObjectStrings__s_getInstance_0()); defer jr_ldrop(&l_gdObjectStrings);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_stringBuilder: i64 = jr_own(StringMaker__new_0()); defer jr_ldrop(&l_stringBuilder);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(jm_toString_0((jx(jm_appendfloat_1((jx(jm_append_1(jm_append_1(jm_append_1(jm_appendfloat_1((jx(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_appendint_1((jx(jm_append_1(jm_append_1(jm_appendint_1((jx(jm_append_1((jx(jm_append_1((jx(jm_append_1(l_stringBuilder, (jx(jgetf_GDOBJECT(l_gdObjectStrings)) or_break jbody))) or_break jbody), (jx(jgetf_COLON(CommonSeps__s_getInstance_0())) or_break jbody))) or_break jbody), GDObject__uget_name(this))) or_break jbody), (jx(jm_hashCode_0(this)) or_break jbody)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_X_LABEL(l_positionStrings)) or_break jbody))) or_break jbody), GDObject__uget_xP(this)), (jx(jgetf_Y_LABEL(l_positionStrings)) or_break jbody))) or_break jbody), GDObject__uget_yP(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_Z_LABEL(l_positionStrings)) or_break jbody))) or_break jbody), GDObject__uget_zOrder(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_WIDTH_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_width(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_HEIGHT_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_height(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_WIDTH_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_halfWidth(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_HEIGHT_LABEL(l_commonLabels)) or_break jbody))) or_break jbody), GDObject__uget_halfHeight(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_ANIMATION(l_graphicsStrings)) or_break jbody))) or_break jbody), GDObject__uget_animation(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_ANGLE(l_graphicsStrings)) or_break jbody)), (jx(jgetf_COLON(l_commonSeps)) or_break jbody))) or_break jbody), GDObject__uget_angleP(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_MOVEMENT_ANGLE(l_graphicsStrings)) or_break jbody)), (jx(jgetf_COLON(l_commonSeps)) or_break jbody))) or_break jbody), GDObject__uget_movement_angle(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_ROTATION(l_graphicsStrings)) or_break jbody)), (jx(jgetf_COLON(l_commonSeps)) or_break jbody))) or_break jbody), GDObject__uget_rotationP(this)), (jx(jgetf_SPACE(l_commonSeps)) or_break jbody)), (jx(jgetf_OPACITY(l_graphicsStrings)) or_break jbody)), (jx(jgetf_COLON(l_commonSeps)) or_break jbody))) or_break jbody), GDObject__uget_opacity(this))) or_break jbody)), jfm); }
    }
    return 0;
}

