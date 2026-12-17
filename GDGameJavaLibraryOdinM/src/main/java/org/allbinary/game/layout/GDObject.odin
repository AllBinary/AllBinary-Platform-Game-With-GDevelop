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
// jfield GDObject logUtil noDecimalTrigTable initialVariables name type behaviorArray isBehaviorEnabledArray hasBehaviorArray offsetBehavior xP yP zOrder rotationP rotationZP angleP movement_angle scaleX scaleY initScaleX initScaleY customScale animation timeScale opacity basicColor widthAtInitialScale heightAtInitialScale width height halfWidth halfHeight updateSinceSetAngle forceAngle offsetX offsetY
GDObject__sinit: i64 = 0;
GDObject__clinit :: proc() -> i64 {
    if GDObject__sinit != 0 { return 0; }
    GDObject__sinit = 1;
    Object__clinit();
    return 0;
}
GDObject__initFields :: proc(this: i64) -> i64 {
    GDObject__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDObject__uset_noDecimalTrigTable(this, NoDecimalTrigTable__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDObject__uset_initialVariables(this, GDInitialVariables__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDObject__uset_behaviorArray(this, jr_newArray(jgetf_MAX(GDBehaviorUtil__s_getInstance_0())));
    if jexc != 0 { return 0; }
    GDObject__uset_isBehaviorEnabledArray(this, jr_newArray(10));
    if jexc != 0 { return 0; }
    GDObject__uset_hasBehaviorArray(this, jr_newArray(10));
    if jexc != 0 { return 0; }
    GDObject__uset_scaleX(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_scaleY(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_initScaleX(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_initScaleY(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_customScale(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_timeScale(this, jd(1.0));
    if jexc != 0 { return 0; }
    GDObject__uset_opacity(this, jd(255.0));
    if jexc != 0 { return 0; }
    GDObject__uset_basicColor(this, jgetf_NULL_COLOR(BasicColorFactory__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDObject__uset_forceAngle(this, 0);
    if jexc != 0 { return 0; }
    GDObject__uset_offsetX(this, jm_getInverseScale_0(GDConfig__s_getInstance_0()));
    if jexc != 0 { return 0; }
    GDObject__uset_offsetY(this, jd(1.00));
    if jexc != 0 { return 0; }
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
        GDObject__uset_name(this, l_name);
        GDObject__uset_type(this, l_type);
        jm_updateSize_2(this, l_width, l_height);
        if jexc != 0 { return 0; }
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            GDObject__uset_offsetBehavior(this, BaseOffsetBehavior__s_getInstance_0());
            if jexc != 0 { return 0; }
        } else {
            GDObject__uset_offsetBehavior(this, OffsetBehavior__s_getInstance_0());
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDObject__new_4 :: proc(p_width: i64, p_height: i64, p_name: i64, p_type: i64) -> i64 {
    GDObject__clinit();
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
        GDObject__uset_xP(this, l_x);
        GDObject__uset_yP(this, l_y);
        GDObject__uset_zOrder(this, l_zOrder);
    return 0;
}
GDObject__m_updateScale_2 :: proc(this: i64, p_scaleX: i64, p_scaleY: i64) -> i64 {
    l_scaleX: i64 = p_scaleX;
    l_scaleY: i64 = p_scaleY;
        GDObject__uset_initScaleX(this, l_scaleX);
        GDObject__uset_initScaleY(this, l_scaleY);
        jm_updateSize_2(this, jr_d2i((jd2f(jd(jf(jd2f(jl2d(GDObject__uget_width(this)))) * jf(l_scaleX))))), jr_d2i((jd2f(jd(jf(jd2f(jl2d(GDObject__uget_height(this)))) * jf(l_scaleY))))));
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_updateSize_2 :: proc(this: i64, p_width: i64, p_height: i64) -> i64 {
    l_width: i64 = p_width;
    l_height: i64 = p_height;
        GDObject__uset_width(this, l_width);
        GDObject__uset_height(this, l_height);
        GDObject__uset_halfWidth(this, jidiv(l_width, 2));
        GDObject__uset_halfHeight(this, jidiv(l_height, 2));
    return 0;
}
GDObject__m_ForceAngle_0 :: proc(this: i64) -> i64 {
        { return GDObject__uget_forceAngle(this); }
    return 0;
}
GDObject__m_getAnimationFromIndex_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        { return jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()); }
    return 0;
}
GDObject__m_getAnimation_1 :: proc(this: i64, p_animationName: i64) -> i64 {
    l_animationName: i64 = p_animationName;
        jthrow(RuntimeException__new_0());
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
        { return GDObject__uget_width(this); }
    return 0;
}
GDObject__m_Height_1 :: proc(this: i64, p_graphicsCanBeNull: i64) -> i64 {
    l_graphicsCanBeNull: i64 = p_graphicsCanBeNull;
        { return GDObject__uget_height(this); }
    return 0;
}
GDObject__m_setX_1 :: proc(this: i64, p_x: i64) -> i64 {
    l_x: i64 = p_x;
        jm_setX_b_1(this, jr_d2i(l_x));
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_setX_b_1 :: proc(this: i64, p_x: i64) -> i64 {
    l_x: i64 = p_x;
        GDObject__uset_xP(this, l_x);
    return 0;
}
GDObject__m_setY_1 :: proc(this: i64, p_y: i64) -> i64 {
    l_y: i64 = p_y;
        jm_setY_b_1(this, jr_d2i(l_y));
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_setY_b_1 :: proc(this: i64, p_y: i64) -> i64 {
    l_y: i64 = p_y;
        GDObject__uset_yP(this, l_y);
    return 0;
}
GDObject__m_X_0 :: proc(this: i64) -> i64 {
        { return GDObject__uget_xP(this); }
    return 0;
}
GDObject__m_Y_0 :: proc(this: i64) -> i64 {
        { return GDObject__uget_yP(this); }
    return 0;
}
GDObject__m_X2_0 :: proc(this: i64) -> i64 {
        { return ji(GDObject__uget_xP(this) + GDObject__uget_width(this)); }
    return 0;
}
GDObject__m_Y2_0 :: proc(this: i64) -> i64 {
        { return ji(GDObject__uget_yP(this) + GDObject__uget_height(this)); }
    return 0;
}
GDObject__m_PointX_1 :: proc(this: i64, p_point: i64) -> i64 {
    l_point: i64 = p_point;
        l_adjustedAngle: i64 = GDObject__uget_angleP(this);
        for jt(jb(l_adjustedAngle > 359)) {
            l_adjustedAngle = ji(l_adjustedAngle - 360);
        }
        for jt(jb(l_adjustedAngle < 0)) {
            l_adjustedAngle = ji(l_adjustedAngle + 360);
        }
        l_x: i64 = jidiv(ji((jlmul(jm_cos_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle), (ji(ji(jm_getX_0(l_point) - GDObject__uget_halfWidth(this)) - (jidiv(GDObject__uget_halfWidth(this), 2))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
        if jexc != 0 { return 0; }
        { return ji((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_xP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_x))) * jf(GDObject__uget_offsetX(this))))))))) + jf(jm_PointX_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfWidth(this))))))); }
    return 0;
}
GDObject__m_PointY_1 :: proc(this: i64, p_point: i64) -> i64 {
    l_point: i64 = p_point;
        l_adjustedAngle: i64 = GDObject__uget_angleP(this);
        for jt(jb(l_adjustedAngle > 359)) {
            l_adjustedAngle = ji(l_adjustedAngle - 360);
        }
        for jt(jb(l_adjustedAngle < 0)) {
            l_adjustedAngle = ji(l_adjustedAngle + 360);
        }
        if jt(jb(jm_getX_0(l_point) > GDObject__uget_halfWidth(this))) {
            l_y: i64 = jidiv(ji((jlmul(jm_sin_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle), (ji(jm_getY_0(l_point) - (jidiv(GDObject__uget_halfHeight(this), 2))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
            if jexc != 0 { return 0; }
            { return ji((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_yP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_y))) * jf(GDObject__uget_offsetY(this))))))))) + jf(jm_PointY_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfHeight(this))))))); }
        } else {
            l_y: i64 = jidiv(ji((jlmul(jm_sin_1(GDObject__uget_noDecimalTrigTable(this), l_adjustedAngle), ji(0 - (ji(jm_getY_0(l_point) - (jidiv(GDObject__uget_halfHeight(this), 2)))))))), jgetf_SCALE(GDObject__uget_noDecimalTrigTable(this)));
            if jexc != 0 { return 0; }
            { return ji((jd2f(jd(jf(jd2f(jd(jf(jd2f(jl2d(GDObject__uget_yP(this)))) + jf((jd2f(jd(jf(jd2f(jl2d(l_y))) * jf(GDObject__uget_offsetY(this))))))))) + jf(jm_PointY_1(GDObject__uget_offsetBehavior(this), GDObject__uget_halfHeight(this))))))); }
        }
    return 0;
}
GDObject__m_setAngle_1 :: proc(this: i64, p_angle: i64) -> i64 {
    l_angle: i64 = p_angle;
        GDObject__uset_angleP(this, l_angle);
    return 0;
}
GDObject__m_setAngle_2 :: proc(this: i64, p_angle: i64, p_gameLayer: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_gameLayer: i64 = p_gameLayer;
        GDObject__uset_updateSinceSetAngle(this, 0);
        l_adjustedAngle: i64 = l_angle;
        for jt(jb(l_adjustedAngle > 359)) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle - 360));
        }
        for jt(jb(l_adjustedAngle < 0)) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle + 360));
        }
        GDObject__uset_angleP(this, l_adjustedAngle);
        jm_setRotation_1(l_gameLayer, l_adjustedAngle);
        if jexc != 0 { return 0; }
    return 0;
}
GDObject__m_Angle_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
        { return GDObject__uget_angleP(this); }
    return 0;
}
GDObject__m_Angle_0 :: proc(this: i64) -> i64 {
        { return GDObject__uget_angleP(this); }
    return 0;
}
GDObject__m_Variable_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDObject__m_Variable_b_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        { return l_value; }
    return 0;
}
GDObject__m_VariableChildCount_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDObject__m_VariableChildCount_b_1 :: proc(this: i64, p_array: i64) -> i64 {
    l_array: i64 = p_array;
        { return jr_alen(l_array); }
    return 0;
}
GDObject__m_ObjectName_0 :: proc(this: i64) -> i64 {
        { return GDObject__uget_name(this); }
    return 0;
}
GDObject__m_reset_0 :: proc(this: i64) -> i64 {
    return 0;
}
GDObject__m_getBehavior_1 :: proc(this: i64, p_index: i64) -> i64 {
    l_index: i64 = p_index;
        { return jr_aget(GDObject__uget_behaviorArray(this), l_index); }
    return 0;
}
GDObject__m_toShortString_0 :: proc(this: i64) -> i64 {
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gdObjectStrings: i64 = GDObjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_positionStrings: i64 = PositionStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonLabels: i64 = CommonLabels__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_stringBuilder: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        { return jm_toString_0(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(jm_append_1(jm_append_1(l_stringBuilder, jgetf_GDOBJECT(l_gdObjectStrings)), jgetf_COLON(CommonSeps__s_getInstance_0())), GDObject__uget_name(this)), jgetf_SPACE(l_commonSeps)), jgetf_X_LABEL(l_positionStrings)), GDObject__uget_xP(this)), jgetf_Y_LABEL(l_positionStrings)), GDObject__uget_yP(this)), jgetf_WIDTH_LABEL(l_commonLabels)), GDObject__uget_width(this)), jgetf_HEIGHT_LABEL(l_commonLabels)), GDObject__uget_height(this))); }
    return 0;
}
GDObject__m_toString_0 :: proc(this: i64) -> i64 {
        l_commonSeps: i64 = CommonSeps__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_graphicsStrings: i64 = GraphicsStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_positionStrings: i64 = PositionStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_commonLabels: i64 = CommonLabels__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_gdObjectStrings: i64 = GDObjectStrings__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_stringBuilder: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        { return jm_toString_0(jm_appendfloat_1(jm_append_1(jm_append_1(jm_append_1(jm_appendfloat_1(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_appendint_1(jm_append_1(jm_append_1(jm_append_1(l_stringBuilder, jgetf_GDOBJECT(l_gdObjectStrings)), jgetf_COLON(CommonSeps__s_getInstance_0())), GDObject__uget_name(this)), jm_hashCode_0(this)), jgetf_SPACE(l_commonSeps)), jgetf_X_LABEL(l_positionStrings)), GDObject__uget_xP(this)), jgetf_Y_LABEL(l_positionStrings)), GDObject__uget_yP(this)), jgetf_SPACE(l_commonSeps)), jgetf_Z_LABEL(l_positionStrings)), GDObject__uget_zOrder(this)), jgetf_SPACE(l_commonSeps)), jgetf_WIDTH_LABEL(l_commonLabels)), GDObject__uget_width(this)), jgetf_SPACE(l_commonSeps)), jgetf_HEIGHT_LABEL(l_commonLabels)), GDObject__uget_height(this)), jgetf_SPACE(l_commonSeps)), jgetf_WIDTH_LABEL(l_commonLabels)), GDObject__uget_halfWidth(this)), jgetf_SPACE(l_commonSeps)), jgetf_HEIGHT_LABEL(l_commonLabels)), GDObject__uget_halfHeight(this)), jgetf_SPACE(l_commonSeps)), jgetf_ANIMATION(l_graphicsStrings)), GDObject__uget_animation(this)), jgetf_SPACE(l_commonSeps)), jgetf_ANGLE(l_graphicsStrings)), jgetf_COLON(l_commonSeps)), GDObject__uget_angleP(this)), jgetf_SPACE(l_commonSeps)), jgetf_MOVEMENT_ANGLE(l_graphicsStrings)), jgetf_COLON(l_commonSeps)), GDObject__uget_movement_angle(this)), jgetf_SPACE(l_commonSeps)), jgetf_ROTATION(l_graphicsStrings)), jgetf_COLON(l_commonSeps)), GDObject__uget_rotationP(this)), jgetf_SPACE(l_commonSeps)), jgetf_OPACITY(l_graphicsStrings)), jgetf_COLON(l_commonSeps)), GDObject__uget_opacity(this))); }
    return 0;
}

