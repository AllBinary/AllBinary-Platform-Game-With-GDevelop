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
// jpackage org.allbinary.game.layer
// jimport javax.microedition.khronos.opengles.GL
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.NullGraphics
// jimport org.allbinary.animation.Animation
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.NullIndexedAnimationFactory
// jimport org.allbinary.animation.RotationAnimation
// jimport org.allbinary.animation.text.TextChangeListener
// jimport org.allbinary.canvas.Processor
// jimport org.allbinary.game.combat.CombatBaseBehavior
// jimport org.allbinary.game.combat.damage.DamageableBaseBehavior
// jimport org.allbinary.game.combat.destroy.GDDestroyableSimpleBehavior
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
// jimport org.allbinary.game.multiplayer.layer.RemoteInfo
// jimport org.allbinary.game.physics.velocity.VelocityProperties
// jimport org.allbinary.game.physics.velocity.DragVelocityBehavior
// jimport org.allbinary.game.physics.velocity.VelocityBehaviorBase
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.math.ScaleFactorFactory
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.math.FrameUtil
// jimport org.allbinary.media.ScaleProperties
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.view.ViewPosition
// jimport org.allbinary.view.ViewPositionBase
// jimport org.allbinary.animation.text.TextInterface
// jimport org.allbinary.graphics.color.BasicColorFactory

// jclass GDGameLayer extends MultiPlayerGameLayer
// jfield GDGameLayer stringUtil frameUtil scaleFactorFactory SCALE_FACTOR SCALE_FACTOR2 quarterWidth quarterHeight combatBaseBehaviorP initIndexedAnimationInterfaceArrayP indexedAnimationInterfaceArrayP resetAnimationBehavior velocityInterface realX realY dimensionalBehavior gameLayerList gameLayerDestroyedList behaviorList rectangleArrayOfArrays linkedGDGameLayerList gdObject primitiveDrawing scalableProcessor moveProcessor processor velocityBehavior textChangeListener
GDGameLayer__sinit: i64 = 0;
GDGameLayer__sv_HACK_ANIMATION_NAME: i64 = 0;
GDGameLayer__sget_HACK_ANIMATION_NAME :: proc() -> i64 { GDGameLayer__clinit(); return GDGameLayer__sv_HACK_ANIMATION_NAME; }
GDGameLayer__sset_HACK_ANIMATION_NAME :: proc(v: i64) -> i64 { GDGameLayer__clinit(); GDGameLayer__sv_HACK_ANIMATION_NAME = v; return v; }
GDGameLayer__clinit :: proc() -> i64 {
    if GDGameLayer__sinit != 0 { return 0; }
    GDGameLayer__sinit = 1;
    MultiPlayerGameLayer__clinit();
    GDGameLayer__sv_HACK_ANIMATION_NAME = jr_str("ttack");
    return 0;
}
GDGameLayer__initFields :: proc(this: i64) -> i64 {
    GDGameLayer__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_scaleFactorFactory(this, ScaleFactorFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_SCALE_FACTOR(this, jgetf_DEFAULT_SCALE_FACTOR(GDGameLayer__uget_scaleFactorFactory(this)));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_SCALE_FACTOR2(this, ji(GDGameLayer__uget_SCALE_FACTOR(this) * 2));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_quarterWidth(this, ji((jishr(jm_getHalfWidth_0(this), 1)) - 1));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_quarterHeight(this, ji((jishr(jm_getHalfHeight_0(this), 1)) - 1));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_indexedAnimationInterfaceArrayP(this, NullIndexedAnimationFactory__sget_NULL_INDEXED_ANIMATION_ARRAY());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_linkedGDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_scalableProcessor(this, ScalableBaseProcessor__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_moveProcessor(this, MoveProcessor__new_2(this, this));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_processor(this, GDGameLayer__uget_moveProcessor(this));
    if jexc != 0 { return 0; }
    GDGameLayer__uset_velocityBehavior(this, DragVelocityBehavior__sget_instance());
    if jexc != 0 { return 0; }
    GDGameLayer__uset_textChangeListener(this, GDTextChangeListener__new_2(this, this));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__init_16 :: proc(this: i64, p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_velocityInterface: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_viewPosition: i64, p_gdObject: i64, p_animationBehavior: i64, p_rotationAdjustment: i64) -> i64 {
    l_primitiveDrawing: i64 = p_primitiveDrawing;
    l_gameLayerList: i64 = p_gameLayerList;
    l_gameLayerDestroyedList: i64 = p_gameLayerDestroyedList;
    l_behaviorList: i64 = p_behaviorList;
    l_velocityInterface: i64 = p_velocityInterface;
    l_remoteInfo: i64 = p_remoteInfo;
    l_groupInterface: i64 = p_groupInterface;
    l_gdName: i64 = p_gdName;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
    l_proceduralAnimationInterfaceFactoryInterfaceArray: i64 = p_proceduralAnimationInterfaceFactoryInterfaceArray;
    l_layerInfo: i64 = p_layerInfo;
    l_rectangleArrayOfArrays: i64 = p_rectangleArrayOfArrays;
    l_viewPosition: i64 = p_viewPosition;
    l_gdObject: i64 = p_gdObject;
    l_animationBehavior: i64 = p_animationBehavior;
    l_rotationAdjustment: i64 = p_rotationAdjustment;
        MultiPlayerGameLayer__init_5(this, l_remoteInfo, l_groupInterface, l_gdName, l_layerInfo, l_viewPosition);
        if jexc != 0 { return 0; }
        GDGameLayer__initFields(this);
        GDGameLayer__uset_primitiveDrawing(this, l_primitiveDrawing);
        GDGameLayer__uset_gameLayerList(this, l_gameLayerList);
        GDGameLayer__uset_gameLayerDestroyedList(this, l_gameLayerDestroyedList);
        GDGameLayer__uset_behaviorList(this, l_behaviorList);
        GDGameLayer__uset_gdObject(this, l_gdObject);
        GDGameLayer__uset_velocityInterface(this, l_velocityInterface);
        jm_initPositionXYZ_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), jgetf_zOrder(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
        jm_initPosition_0(this);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(l_animationInterfaceFactoryInterfaceArray);
        if true {
            l_index: i64 = 0;
            jfirst_N68839 := true;
            for {
                if !jfirst_N68839 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68839 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_animationName: i64 = jm_getAnimationFromIndex_1(GDGameLayer__uget_gdObject(this), l_index);
            if jexc != 0 { break; }
            l_scaleProperties: i64 = ScaleProperties__new_0();
            if jexc != 0 { break; }
            jsetf_scaleX(l_scaleProperties, jlmul(jgetf_initScaleX(GDGameLayer__uget_gdObject(this)), jgetf_customScale(GDGameLayer__uget_gdObject(this))));
            jsetf_scaleY(l_scaleProperties, jlmul(jgetf_initScaleY(GDGameLayer__uget_gdObject(this)), jgetf_customScale(GDGameLayer__uget_gdObject(this))));
            jsetf_scaleWidth(l_scaleProperties, jm_Width_1(GDGameLayer__uget_gdObject(this), NullGraphics__sget_NULL_GRAPHICS()));
            if jexc != 0 { break; }
            jsetf_scaleHeight(l_scaleProperties, jm_Height_1(GDGameLayer__uget_gdObject(this), NullGraphics__sget_NULL_GRAPHICS()));
            if jexc != 0 { break; }
            if jt(jb(jt(jb(l_animationName != jgetf_EMPTY_STRING(StringUtil__s_getInstance_0()))) && jt(jb(jm_indexOf_1(l_animationName, GDGameLayer__sget_HACK_ANIMATION_NAME()) >= 0)))) {
                jsetf_shouldScale(l_scaleProperties, 1);
            }
            jm_setInitialScale_1(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index), l_scaleProperties);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        GDGameLayer__uset_initIndexedAnimationInterfaceArrayP(this, jm_init_2(l_animationBehavior, GDGameLayer__uget_gdObject(this), l_animationInterfaceFactoryInterfaceArray));
        if jexc != 0 { return 0; }
        jm_setIndexedAnimationInterfaceArray_1(this, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        if jexc != 0 { return 0; }
        if jt(jb(jt(jb(jm_getSize_0(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0)) >= 90)) && jt(l_rotationAdjustment))) {
            GDGameLayer__uset_resetAnimationBehavior(this, ResetRotationAnimationBehavior__s_getInstance_0());
            if jexc != 0 { return 0; }
        } else {
            GDGameLayer__uset_resetAnimationBehavior(this, ResetAnimationBehavior__s_getInstance_0());
            if jexc != 0 { return 0; }
        }
        jm_add_1(l_animationBehavior, this);
        if jexc != 0 { return 0; }
        l_dimensionalBehavior: i64 = 0;
        if jt(jb(jt(jb(jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this)) > 0)) && jt(jm_isThreed_0(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0))))) {
            l_dimensionalBehavior = GDThreedBehavior__new_2(l_animationBehavior, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
            if jexc != 0 { return 0; }
        } else {
            l_dimensionalBehavior = GDTwodBehavior__new_1(l_animationBehavior);
            if jexc != 0 { return 0; }
        }
        GDGameLayer__uset_dimensionalBehavior(this, l_dimensionalBehavior);
        GDGameLayer__uset_combatBaseBehaviorP(this, CombatBaseBehavior__new_2(DamageableBaseBehavior__s_getInstance_0(), GDDestroyableSimpleBehavior__new_1(this)));
        if jexc != 0 { return 0; }
        jm_reset_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_gdObject);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_rectangleArrayOfArrays(this, l_rectangleArrayOfArrays);
    return 0;
}
GDGameLayer__new_16 :: proc(p_primitiveDrawing: i64, p_gameLayerList: i64, p_gameLayerDestroyedList: i64, p_behaviorList: i64, p_velocityInterface: i64, p_remoteInfo: i64, p_groupInterface: i64, p_gdName: i64, p_animationInterfaceFactoryInterfaceArray: i64, p_proceduralAnimationInterfaceFactoryInterfaceArray: i64, p_layerInfo: i64, p_rectangleArrayOfArrays: i64, p_viewPosition: i64, p_gdObject: i64, p_animationBehavior: i64, p_rotationAdjustment: i64) -> i64 {
    GDGameLayer__clinit();
    this := jnew(jcid_GDGameLayer, jsize_GDGameLayer);
    GDGameLayer__init_16(this, p_primitiveDrawing, p_gameLayerList, p_gameLayerDestroyedList, p_behaviorList, p_velocityInterface, p_remoteInfo, p_groupInterface, p_gdName, p_animationInterfaceFactoryInterfaceArray, p_proceduralAnimationInterfaceFactoryInterfaceArray, p_layerInfo, p_rectangleArrayOfArrays, p_viewPosition, p_gdObject, p_animationBehavior, p_rotationAdjustment);
    if jexc != 0 { return 0; }
    return this;
}
GDGameLayer__m_hasCollisionMask_0 :: proc(this: i64) -> i64 {
        if jt(jb(jt(jb(jt(jb(GDGameLayer__uget_rectangleArrayOfArrays(this) != 0)) && jt(jb(jr_alen(GDGameLayer__uget_rectangleArrayOfArrays(this)) > 0)))) && jt(jb(jr_alen(jr_aget(GDGameLayer__uget_rectangleArrayOfArrays(this), 0)) > 0)))) {
            { return 1; }
        } else {
            { return 0; }
        }
    return 0;
}
GDGameLayer__m_setGDObject_1 :: proc(this: i64, p_gdObject: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        if true {
            l_index: i64 = 0;
            jfirst_N70736 := true;
            for {
                if !jfirst_N70736 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N70736 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_setFrame_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index), jm_getFrameForAngle_2(GDGameLayer__uget_frameUtil(this), jr_i16(0), 1));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jsetf_angleP(l_gdObject, jgetf_angleP(GDGameLayer__uget_gdObject(this)));
        jm_setAnimationArray_1(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this)), GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        if jexc != 0 { return 0; }
        jm_setIndexedAnimationInterfaceArray_1(this, GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        if jexc != 0 { return 0; }
        jm_reset_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_gdObject);
        if jexc != 0 { return 0; }
        GDGameLayer__uset_gdObject(this, l_gdObject);
        jm_initPositionXYZ_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), jgetf_zOrder(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
        jm_initPosition_0(this);
        if jexc != 0 { return 0; }
        jm_setDestroyed_1(this, 0);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_set_1 :: proc(this: i64, p_gl: i64) -> i64 {
    l_gl: i64 = p_gl;
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        l_openGLSurfaceChangedInterface: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N71324 := true;
            for {
                if !jfirst_N71324 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N71324 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_openGLSurfaceChangedInterface = jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index);
            if jexc != 0 { break; }
            jm_set_1(l_openGLSurfaceChangedInterface, l_gl);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_getVelocityProperties_0 :: proc(this: i64) -> i64 {
        { return GDGameLayer__uget_velocityInterface(this); }
    return 0;
}
GDGameLayer__m_setRotation_1 :: proc(this: i64, p_angleAdjustment: i64) -> i64 {
    l_angleAdjustment: i64 = p_angleAdjustment;
        jm_setRotation_2(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this)), this, l_angleAdjustment);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_getInitIndexedAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
        { return GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this); }
    return 0;
}
GDGameLayer__m_setIndexedAnimationInterfaceArray_1 :: proc(this: i64, p_animationInterface: i64) -> i64 {
    l_animationInterface: i64 = p_animationInterface;
        GDGameLayer__uset_indexedAnimationInterfaceArrayP(this, l_animationInterface);
    return 0;
}
GDGameLayer__m_getIndexedAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
        { return GDGameLayer__uget_indexedAnimationInterfaceArrayP(this); }
    return 0;
}
GDGameLayer__m_getIndexedAnimationInterface_0 :: proc(this: i64) -> i64 {
        { return jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this))); }
    return 0;
}
GDGameLayer__m_getCombatBaseBehavior_0 :: proc(this: i64) -> i64 {
        { return GDGameLayer__uget_combatBaseBehaviorP(this); }
    return 0;
}
GDGameLayer__m_damage_2 :: proc(this: i64, p_damage: i64, p_damageType: i64) -> i64 {
    l_damage: i64 = p_damage;
    l_damageType: i64 = p_damageType;
        jm_damage_2(jm_getDamageableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this)), l_damage, l_damageType);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_getDamage_1 :: proc(this: i64, p_damageType: i64) -> i64 {
    l_damageType: i64 = p_damageType;
        { return jm_getDamage_1(jm_getDamageableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this)), l_damageType); }
    return 0;
}
GDGameLayer__m_isDestroyed_0 :: proc(this: i64) -> i64 {
        { return jm_isDestroyed_0(jm_getDestroyableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this))); }
    return 0;
}
GDGameLayer__m_setDestroyed_1 :: proc(this: i64, p_destroyed: i64) -> i64 {
    l_destroyed: i64 = p_destroyed;
        jm_remove_1(GDGameLayer__uget_gameLayerList(this), this);
        if jexc != 0 { return 0; }
        jm_add_1(GDGameLayer__uget_gameLayerDestroyedList(this), this);
        if jexc != 0 { return 0; }
        jm_setDestroyed_1(jm_getDestroyableBaseBehavior_0(GDGameLayer__uget_combatBaseBehaviorP(this)), l_destroyed);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_move_0 :: proc(this: i64) -> i64 {
        l_velocityX: i64 = jm_getUnscaled_0(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this)));
        if jexc != 0 { return 0; }
        l_velocityY: i64 = jm_getUnscaled_0(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this)));
        if jexc != 0 { return 0; }
        GDGameLayer__uset_realX(this, jladd(GDGameLayer__uget_realX(this), l_velocityX));
        GDGameLayer__uset_realY(this, jladd(GDGameLayer__uget_realY(this), l_velocityY));
        l_scaleFactorValue: i64 = jgetf_DEFAULT_SCALE_VALUE(GDGameLayer__uget_scaleFactorFactory(this));
        l_x: i64 = ji((jldiv(GDGameLayer__uget_realX(this), l_scaleFactorValue)));
        l_y: i64 = ji((jldiv(GDGameLayer__uget_realY(this), l_scaleFactorValue)));
        MultiPlayerGameLayer__m_setPosition_3(this, l_x, l_y, GDGameLayer__uget_z(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_isMovingX_0 :: proc(this: i64) -> i64 {
        { return ji((jidiv(jm_getScaled_0(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))), GDGameLayer__uget_SCALE_FACTOR(this)))); }
    return 0;
}
GDGameLayer__m_isMovingY_0 :: proc(this: i64) -> i64 {
        { return ji((jidiv(jm_getScaled_0(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this))), GDGameLayer__uget_SCALE_FACTOR(this)))); }
    return 0;
}
GDGameLayer__m_setPosition_3 :: proc(this: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
        MultiPlayerGameLayer__m_setPosition_3(this, l_x, l_y, l_z);
        if jexc != 0 { return 0; }
        l_scaleFactorValue: i64 = jgetf_DEFAULT_SCALE_VALUE(ScaleFactorFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        GDGameLayer__uset_realX(this, ji(l_x * l_scaleFactorValue));
        GDGameLayer__uset_realY(this, ji(l_y * l_scaleFactorValue));
    return 0;
}
GDGameLayer__m_AddForceUsingPolarCoordinates_3 :: proc(this: i64, p_angle: i64, p_length: i64, p_clearing: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_length: i64 = p_length;
    l_clearing: i64 = p_clearing;
        l_adjustedAngle: i64 = jr_i16(jr_d2i(l_angle));
        for jt(jb(l_adjustedAngle > 359)) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle - 360));
        }
        for jt(jb(l_adjustedAngle < 0)) {
            l_adjustedAngle = jr_i16(ji(l_adjustedAngle + 360));
        }
        jsetf_forceAngle(GDGameLayer__uget_gdObject(this), l_adjustedAngle);
        jm_setVelocityi_3(GDGameLayer__uget_velocityInterface(this), jlmul(jr_d2l(l_length), GDGameLayer__uget_SCALE_FACTOR2(this)), l_adjustedAngle, 0);
        if jexc != 0 { return 0; }
        if jt(jb(jf(l_clearing) == jf(jd(1.0)))) {
            if jt(jb(GDGameLayer__uget_processor(this) == GDGameLayer__uget_moveProcessor(this))) {
                GDGameLayer__uset_processor(this, MoveAndUpdateProcessor__new_2(this, this));
                if jexc != 0 { return 0; }
            }
        }
    return 0;
}
GDGameLayer__m_StopForce_0 :: proc(this: i64) -> i64 {
        jm_setVelocityi_3(GDGameLayer__uget_velocityInterface(this), 0, 0, 0);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AddForce_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        jm_setint_1(jm_getVelocityXBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this)), ji(l_x * GDGameLayer__uget_SCALE_FACTOR2(this)));
        if jexc != 0 { return 0; }
        jm_setint_1(jm_getVelocityYBasicDecimalP_0(GDGameLayer__uget_velocityInterface(this)), ji(l_y * GDGameLayer__uget_SCALE_FACTOR2(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_updatePosition_0 :: proc(this: i64) -> i64 {
        jm_setPosition_3(this, jgetf_xP(GDGameLayer__uget_gdObject(this)), jgetf_yP(GDGameLayer__uget_gdObject(this)), jgetf_zOrder(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_updateSize_0 :: proc(this: i64) -> i64 {
        jm_setWidth_1(this, jgetf_width(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
        jm_setHeight_1(this, jgetf_height(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_process_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
        jm_processt_1(GDGameLayer__uget_processor(this), l_timeDelta);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_updateGDObject_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
        jm_setX_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_x(this));
        if jexc != 0 { return 0; }
        jm_setY_1(GDGameLayer__uget_gdObject(this), GDGameLayer__uget_y(this));
        if jexc != 0 { return 0; }
        jm_updateRotation_1(this, l_timeDelta);
        if jexc != 0 { return 0; }
        l_opacity: i64 = ji(jgetf_opacity(GDGameLayer__uget_gdObject(this)));
        if jt(jb(l_opacity < 0)) {
            l_opacity = 0;
        }
        l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
        if true {
            l_index: i64 = 0;
            jfirst_N74687 := true;
            for {
                if !jfirst_N74687 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N74687 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_setAlpha_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index), l_opacity);
            if jexc != 0 { break; }
            jm_process_2(GDGameLayer__uget_scalableProcessor(this), this, jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index));
            if jexc != 0 { break; }
            if jt(jb(jgetf_basicColor(GDGameLayer__uget_gdObject(this)) != jgetf_NULL_COLOR(BasicColorFactory__s_getInstance_0()))) {
                jm_changeBasicColor_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index), jgetf_basicColor(GDGameLayer__uget_gdObject(this)));
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_resetAnimation_0 :: proc(this: i64) -> i64 {
        jm_resetAnimation_2(GDGameLayer__uget_resetAnimationBehavior(this), GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_animate_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
        jm_reduce_3(GDGameLayer__uget_velocityBehavior(this), GDGameLayer__uget_velocityInterface(this), 30, 100);
        if jexc != 0 { return 0; }
        jm_animate_3(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this)), GDGameLayer__uget_gdObject(this), GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_timeDelta);
        if jexc != 0 { return 0; }
        jm_nextFrame_0(GDGameLayer__uget_primitiveDrawing(this));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_updateRotation_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
        jm_updateRotation_2(GDGameLayer__uget_dimensionalBehavior(this), this, l_timeDelta);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setScalable_0 :: proc(this: i64) -> i64 {
        if jt(jb(GDGameLayer__uget_scalableProcessor(this) == ScalableBaseProcessor__s_getInstance_0())) {
            l_size: i64 = jr_alen(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this));
            if true {
                l_index: i64 = 0;
                jfirst_N75481 := true;
                for {
                    if !jfirst_N75481 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N75481 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                jm_setMaxScale_2(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), l_index), jd(5.0), jd(5.0));
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
        }
        GDGameLayer__uset_scalableProcessor(this, ScalableProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_isDestination_1 :: proc(this: i64, p_gdGameLayer: i64) -> i64 {
    l_gdGameLayer: i64 = p_gdGameLayer;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_AnimationFrameCount_0 :: proc(this: i64) -> i64 {
        { return jm_getSize_0(jm_getIndexedAnimationInterface_0(this)); }
    return 0;
}
GDGameLayer__m_paint_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
        for {
            MultiPlayerGameLayer__m_paintFirst_1(this, l_graphics);
            if jexc != 0 { break; }
            l_viewPosition: i64 = jm_getViewPosition_0(this);
            if jexc != 0 { break; }
            l_x: i64 = jm_getX_0(l_viewPosition);
            if jexc != 0 { break; }
            l_y: i64 = jm_getY_0(l_viewPosition);
            if jexc != 0 { break; }
            jm_paintXY_3(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this))), l_graphics, l_x, l_y);
            if jexc != 0 { break; }
            jm_paintXY_3(GDGameLayer__uget_primitiveDrawing(this), l_graphics, l_x, l_y);
            if jexc != 0 { break; }
            jm_paintDebug_1(this, l_graphics);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameLayer__uget_logUtil(this), jgetf_EXCEPTION(GDGameLayer__uget_commonStrings(this)), this, jr_str("paint"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_paintThreed_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
        for {
            l_viewPosition: i64 = jm_getViewPosition_0(this);
            if jexc != 0 { break; }
            l_x: i64 = jm_getX_0(l_viewPosition);
            if jexc != 0 { break; }
            l_y: i64 = jm_getY_0(l_viewPosition);
            if jexc != 0 { break; }
            l_z: i64 = jm_getZ_0(l_viewPosition);
            if jexc != 0 { break; }
            jm_paintThreedXYZ_4(jr_aget(GDGameLayer__uget_indexedAnimationInterfaceArrayP(this), jgetf_animation(GDGameLayer__uget_gdObject(this))), l_graphics, l_x, l_y, l_z);
            if jexc != 0 { break; }
            jm_paintThreedXYZ_4(GDGameLayer__uget_primitiveDrawing(this), l_graphics, l_x, l_y, l_z);
            if jexc != 0 { break; }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GDGameLayer__uget_logUtil(this), jgetf_EXCEPTION(GDGameLayer__uget_commonStrings(this)), this, jr_str("paintThreed"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_paintPoints_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    return 0;
}
GDGameLayer__m_paintAngle_2 :: proc(this: i64, p_angle: i64, p_graphics: i64) -> i64 {
    l_angle: i64 = p_angle;
    l_graphics: i64 = p_graphics;
        l_adjustedAngle: i64 = l_angle;
    return 0;
}
GDGameLayer__m_paintDebug_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
        MultiPlayerGameLayer__m_paintDebug_1(this, l_graphics);
        if jexc != 0 { return 0; }
        jm_paint_2(jm_getCollidableInferface_0(this), this, l_graphics);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setBasicColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
        jm_setBasicColorP_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0), l_basicColor);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setBackgroundBasicColor_1 :: proc(this: i64, p_basicColor: i64) -> i64 {
    l_basicColor: i64 = p_basicColor;
        jm_setBackgroundBasicColorP_1(jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0), l_basicColor);
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setText_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        jm_setText_b_1(this, jr_strOfLong(l_value));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_setText_b_1 :: proc(this: i64, p_text: i64) -> i64 {
    l_text: i64 = p_text;
        l_textInterface: i64 = (jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0));
        if jexc != 0 { return 0; }
        if jt(jb(l_text == 0)) {
            jm_setTextWithOnMeasure_2(l_textInterface, jgetf_EMPTY_STRING(GDGameLayer__uget_stringUtil(this)), GDGameLayer__uget_textChangeListener(this));
            if jexc != 0 { return 0; }
        } else {
            jm_setTextWithOnMeasure_2(l_textInterface, l_text, GDGameLayer__uget_textChangeListener(this));
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGameLayer__m_onMeasure_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_Text_0 :: proc(this: i64) -> i64 {
        l_textInterface: i64 = (jr_aget(GDGameLayer__uget_initIndexedAnimationInterfaceArrayP(this), 0));
        if jexc != 0 { return 0; }
        { return jm_getText_0(l_textInterface); }
    return 0;
}
GDGameLayer__m_getDimensionalBehavior_0 :: proc(this: i64) -> i64 {
        { return GDGameLayer__uget_dimensionalBehavior(this); }
    return 0;
}
GDGameLayer__m_setValue_1 :: proc(this: i64, p_value: i64) -> i64 {
    l_value: i64 = p_value;
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_Value_0 :: proc(this: i64) -> i64 {
        jthrow(RuntimeException__new_0());
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_toStringAppend_1 :: proc(this: i64, p_stringBuffer: i64) -> i64 {
    l_stringBuffer: i64 = p_stringBuffer;
        MultiPlayerGameLayer__m_toStringAppend_1(this, l_stringBuffer);
        if jexc != 0 { return 0; }
        if jt(jb(GDGameLayer__uget_dimensionalBehavior(this) != 0)) {
            jm_toString_2(jm_getAnimationBehavior_0(GDGameLayer__uget_dimensionalBehavior(this)), GDGameLayer__uget_gdObject(this), l_stringBuffer);
            if jexc != 0 { return 0; }
        }
        jm_append_1(l_stringBuffer, jm_toString_0(GDGameLayer__uget_gdObject(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameLayer__m_toString_0 :: proc(this: i64) -> i64 {
        l_stringBuffer: i64 = StringMaker__new_0();
        if jexc != 0 { return 0; }
        jm_toStringAppend_1(this, l_stringBuffer);
        if jexc != 0 { return 0; }
        { return jm_toString_0(l_stringBuffer); }
    return 0;
}

// jclass MoveProcessor extends Processor
// jfield MoveProcessor jouter gameLayer
// jouter MoveProcessor GDGameLayer
MoveProcessor__sinit: i64 = 0;
MoveProcessor__clinit :: proc() -> i64 {
    if MoveProcessor__sinit != 0 { return 0; }
    MoveProcessor__sinit = 1;
    Processor__clinit();
    return 0;
}
MoveProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MoveProcessor__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveProcessor__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    Processor__init_0(this);
    if jexc != 0 { return 0; }
    MoveProcessor__initFields(this);
            MoveProcessor__uset_gameLayer(this, l_gameLayer);
    return 0;
}
MoveProcessor__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveProcessor__clinit();
    this := jnew(jcid_MoveProcessor, jsize_MoveProcessor);
    MoveProcessor__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
MoveProcessor__m_processt_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
            jm_move_0(MoveProcessor__uget_gameLayer(this));
            if jexc != 0 { return 0; }
    return 0;
}

// jclass MoveAndUpdateProcessor extends Processor
// jfield MoveAndUpdateProcessor jouter gameLayer
// jouter MoveAndUpdateProcessor GDGameLayer
MoveAndUpdateProcessor__sinit: i64 = 0;
MoveAndUpdateProcessor__clinit :: proc() -> i64 {
    if MoveAndUpdateProcessor__sinit != 0 { return 0; }
    MoveAndUpdateProcessor__sinit = 1;
    Processor__clinit();
    return 0;
}
MoveAndUpdateProcessor__initFields :: proc(this: i64) -> i64 {
    return 0;
}
MoveAndUpdateProcessor__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveAndUpdateProcessor__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    Processor__init_0(this);
    if jexc != 0 { return 0; }
    MoveAndUpdateProcessor__initFields(this);
            MoveAndUpdateProcessor__uset_gameLayer(this, l_gameLayer);
    return 0;
}
MoveAndUpdateProcessor__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    MoveAndUpdateProcessor__clinit();
    this := jnew(jcid_MoveAndUpdateProcessor, jsize_MoveAndUpdateProcessor);
    MoveAndUpdateProcessor__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
MoveAndUpdateProcessor__m_processt_1 :: proc(this: i64, p_timeDelta: i64) -> i64 {
    l_timeDelta: i64 = p_timeDelta;
            jm_move_0(MoveAndUpdateProcessor__uget_gameLayer(this));
            if jexc != 0 { return 0; }
            jm_updateGDObject_1(MoveAndUpdateProcessor__uget_gameLayer(this), l_timeDelta);
            if jexc != 0 { return 0; }
    return 0;
}

// jclass GDTextChangeListener extends TextChangeListener
// jfield GDTextChangeListener jouter gameLayer
// jouter GDTextChangeListener GDGameLayer
GDTextChangeListener__sinit: i64 = 0;
GDTextChangeListener__clinit :: proc() -> i64 {
    if GDTextChangeListener__sinit != 0 { return 0; }
    GDTextChangeListener__sinit = 1;
    TextChangeListener__clinit();
    return 0;
}
GDTextChangeListener__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTextChangeListener__init_2 :: proc(this: i64, p_jouter: i64, p_gameLayer: i64) -> i64 {
    GDTextChangeListener__uset_jouter(this, p_jouter);
    l_gameLayer: i64 = p_gameLayer;
    TextChangeListener__init_0(this);
    if jexc != 0 { return 0; }
    GDTextChangeListener__initFields(this);
            GDTextChangeListener__uset_gameLayer(this, l_gameLayer);
    return 0;
}
GDTextChangeListener__new_2 :: proc(p_jouter: i64, p_gameLayer: i64) -> i64 {
    GDTextChangeListener__clinit();
    this := jnew(jcid_GDTextChangeListener, jsize_GDTextChangeListener);
    GDTextChangeListener__init_2(this, p_jouter, p_gameLayer);
    if jexc != 0 { return 0; }
    return this;
}
GDTextChangeListener__m_onMeasure_0 :: proc(this: i64) -> i64 {
            jm_onMeasure_0(GDTextChangeListener__uget_gameLayer(this));
            if jexc != 0 { return 0; }
    return 0;
}

