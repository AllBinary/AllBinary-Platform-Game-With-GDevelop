/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// jimport org.allbinary.animation.AnimationInterfaceFactoryInterface
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.NullRotationAnimationFactory
// jimport org.allbinary.animation.RotationAnimation
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GraphicsStrings
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.math.FrameUtil

// jclass GDRotationBehavior extends GDAnimationBehaviorBase
// jfield GDRotationBehavior frameUtil rotationAnimationInterfaceArrayP
GDRotationBehavior__sinit: i64 = 0;
GDRotationBehavior__clinit :: proc() -> i64 {
    if GDRotationBehavior__sinit != 0 { return 0; }
    GDRotationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    return 0;
}
GDRotationBehavior__initFields :: proc(this: i64) -> i64 {
    GDRotationBehavior__uset_frameUtil(this, FrameUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, jgetf_NULL_ROTATION_ANIMATION_ARRAY(NullRotationAnimationFactory__s_getFactoryInstance_0()));
    if jexc != 0 { return 0; }
    return 0;
}
GDRotationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDRotationBehavior__initFields(this);
}
GDRotationBehavior__new_0 :: proc() -> i64 {
    GDRotationBehavior__clinit();
    this := jnew(jcid_GDRotationBehavior, jsize_GDRotationBehavior);
    GDRotationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDRotationBehavior__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
        l_size: i64 = jr_alen(l_animationInterfaceFactoryInterfaceArray);
        l_initIndexedAnimationInterfaceArray: i64 = jr_newArray(l_size);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66062 := true;
            for {
                if !jfirst_N66062 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66062 = false;
                if !jt(jb(l_index < l_size)) { break; }
            for {
                jr_aset(l_initIndexedAnimationInterfaceArray, l_index, jm_getInstance_1(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index), 0));
                if jexc != 0 { break; }
                break;
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jexc;
                jexc = 0;
                l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                if jexc != 0 { break; }
                jm_put_4(GDRotationBehavior__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_append_1(StringMaker__new_0(), jm_toString_0(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index))), jr_str(" index: ")), l_index)), this, jgetf_CONSTRUCTOR(l_commonStrings), l_e);
                if jexc != 0 { break; }
                jm_put_4(GDRotationBehavior__uget_logUtil(this), jm_toString_0(l_gdObject), this, jgetf_CONSTRUCTOR(l_commonStrings), l_e);
                if jexc != 0 { break; }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, l_initIndexedAnimationInterfaceArray);
        { return l_initIndexedAnimationInterfaceArray; }
    return 0;
}
GDRotationBehavior__m_setAnimationArray_1 :: proc(this: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
        GDRotationBehavior__uset_rotationAnimationInterfaceArrayP(this, l_rotationAnimationInterfaceArray);
    return 0;
}
GDRotationBehavior__m_getRotationAnimationInterfaceArray_0 :: proc(this: i64) -> i64 {
        { return GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this); }
    return 0;
}
GDRotationBehavior__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
        l_size: i64 = jr_alen(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this));
        if true {
            l_index: i64 = 0;
            jfirst_N66877 := true;
            for {
                if !jfirst_N66877 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66877 = false;
                if !jt(jb(l_index < l_size)) { break; }
            jm_setFrame_1(jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), l_index), jm_getFrameForAngle_2(GDRotationBehavior__uget_frameUtil(this), jr_i16(0), 1));
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDRotationBehavior__m_setRotation_2 :: proc(this: i64, p_gameLayer: i64, p_angleAdjustment: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_angleAdjustment: i64 = p_angleAdjustment;
        l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
        l_rotationAnimation: i64 = 0;
        l_rotationAnimation = jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), jgetf_animation(l_gdObject));
        if jexc != 0 { return 0; }
        if jt(jb(l_angleAdjustment > 0)) {
            l_value: i64 = l_angleAdjustment;
            for jt(jb(l_value > 0)) {
                jm_nextRotation_0(l_rotationAnimation);
                if jexc != 0 { break; }
                l_value = jr_i16(l_value - 1);
            }
            if jexc != 0 { return 0; }
        } else {
            l_value: i64 = l_angleAdjustment;
            for jt(jb(l_value < 0)) {
                jm_previousRotation_0(l_rotationAnimation);
                if jexc != 0 { break; }
                l_value = jr_i16(l_value + 1);
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDRotationBehavior__m_toString_2 :: proc(this: i64, p_gdObject: i64, p_stringBuffer: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_stringBuffer: i64 = p_stringBuffer;
        l_rotationAnimation: i64 = jr_aget(GDRotationBehavior__uget_rotationAnimationInterfaceArrayP(this), jgetf_animation(l_gdObject));
        if jexc != 0 { return 0; }
        jm_appendint_1(jm_append_1(l_stringBuffer, jgetf_ANGLE(GraphicsStrings__s_getInstance_0())), ji(jm_getAngle_0(jm_getAngleInfoP_0(l_rotationAnimation))));
        if jexc != 0 { return 0; }
    return 0;
}

