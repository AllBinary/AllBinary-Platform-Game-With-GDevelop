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
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.communication.log.LogUtil

// jclass GDAnimationBehaviorBase extends Object
// jfield GDAnimationBehaviorBase logUtil
GDAnimationBehaviorBase__sinit: i64 = 0;
GDAnimationBehaviorBase__sv_instance: i64 = 0;
GDAnimationBehaviorBase__sget_instance :: proc() -> i64 { GDAnimationBehaviorBase__clinit(); return GDAnimationBehaviorBase__sv_instance; }
GDAnimationBehaviorBase__sset_instance :: proc(v: i64) -> i64 { GDAnimationBehaviorBase__clinit(); GDAnimationBehaviorBase__sv_instance = v; return v; }
GDAnimationBehaviorBase__clinit :: proc() -> i64 {
    if GDAnimationBehaviorBase__sinit != 0 { return 0; }
    GDAnimationBehaviorBase__sinit = 1;
    Object__clinit();
    GDAnimationBehaviorBase__sv_instance = GDAnimationBehaviorBase__new_0();
    return 0;
}
GDAnimationBehaviorBase__initFields :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
GDAnimationBehaviorBase__init_0 :: proc(this: i64) -> i64 {
    Object__init_0(this);
    if jexc != 0 { return 0; }
    return GDAnimationBehaviorBase__initFields(this);
}
GDAnimationBehaviorBase__new_0 :: proc() -> i64 {
    GDAnimationBehaviorBase__clinit();
    this := jnew(jcid_GDAnimationBehaviorBase, jsize_GDAnimationBehaviorBase);
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDAnimationBehaviorBase__s_getInstance_0 :: proc() -> i64 {
    GDAnimationBehaviorBase__clinit();
        { return GDAnimationBehaviorBase__sget_instance(); }
    return 0;
}
GDAnimationBehaviorBase__m_init_2 :: proc(this: i64, p_gdObject: i64, p_animationInterfaceFactoryInterfaceArray: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_animationInterfaceFactoryInterfaceArray: i64 = p_animationInterfaceFactoryInterfaceArray;
        l_size: i64 = jr_alen(l_animationInterfaceFactoryInterfaceArray);
        l_initIndexedAnimationInterfaceArray: i64 = jr_newArray(l_size);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N66035 := true;
            for {
                if !jfirst_N66035 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N66035 = false;
                if !jt(jb(l_index < l_size)) { break; }
            for {
                jr_aset(l_initIndexedAnimationInterfaceArray, l_index, jm_getInstance_1(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index), jm_hashCode_0(l_gdObject)));
                if jexc != 0 { break; }
                break;
            }
            if jexc != 0 && (jr_catch(jcid_Exception)) {
                l_e: i64 = jexc;
                jexc = 0;
                l_commonStrings: i64 = CommonStrings__s_getInstance_0();
                if jexc != 0 { break; }
                jm_put_4(GDAnimationBehaviorBase__uget_logUtil(this), jm_toString_0(jm_appendint_1(jm_append_1(jm_append_1(StringMaker__new_0(), jm_toString_0(jr_aget(l_animationInterfaceFactoryInterfaceArray, l_index))), jr_str(" index: ")), l_index)), this, jgetf_CONSTRUCTOR(l_commonStrings), l_e);
                if jexc != 0 { break; }
                jm_put_4(GDAnimationBehaviorBase__uget_logUtil(this), jm_toString_0(l_gdObject), this, jgetf_CONSTRUCTOR(l_commonStrings), l_e);
                if jexc != 0 { break; }
            }
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        { return l_initIndexedAnimationInterfaceArray; }
    return 0;
}
GDAnimationBehaviorBase__m_setAnimationArray_1 :: proc(this: i64, p_rotationAnimationInterfaceArray: i64) -> i64 {
    l_rotationAnimationInterfaceArray: i64 = p_rotationAnimationInterfaceArray;
    return 0;
}
GDAnimationBehaviorBase__m_add_1 :: proc(this: i64, p_gameLayer: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    return 0;
}
GDAnimationBehaviorBase__m_set_2 :: proc(this: i64, p_gameLayer: i64, p_gdObject: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_gdObject: i64 = p_gdObject;
    return 0;
}
GDAnimationBehaviorBase__m_setRotation_2 :: proc(this: i64, p_gameLayer: i64, p_angleAdjustment: i64) -> i64 {
    l_gameLayer: i64 = p_gameLayer;
    l_angleAdjustment: i64 = p_angleAdjustment;
    return 0;
}
GDAnimationBehaviorBase__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
    return 0;
}
GDAnimationBehaviorBase__m_toString_2 :: proc(this: i64, p_gdObject: i64, p_stringBuffer: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_stringBuffer: i64 = p_stringBuffer;
    return 0;
}

