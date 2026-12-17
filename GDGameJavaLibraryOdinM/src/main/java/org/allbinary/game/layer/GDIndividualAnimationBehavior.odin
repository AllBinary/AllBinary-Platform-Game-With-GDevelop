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
// jimport org.allbinary.animation.IndexedAnimation
// jimport org.allbinary.animation.IndexedAnimationBehavior
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings

// jclass GDIndividualAnimationBehavior extends GDAnimationBehaviorBase
GDIndividualAnimationBehavior__sinit: i64 = 0;
GDIndividualAnimationBehavior__sv_instance: i64 = 0;
GDIndividualAnimationBehavior__sget_instance :: proc() -> i64 { GDIndividualAnimationBehavior__clinit(); return GDIndividualAnimationBehavior__sv_instance; }
GDIndividualAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { GDIndividualAnimationBehavior__clinit(); GDIndividualAnimationBehavior__sv_instance = v; return v; }
GDIndividualAnimationBehavior__clinit :: proc() -> i64 {
    if GDIndividualAnimationBehavior__sinit != 0 { return 0; }
    GDIndividualAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    GDIndividualAnimationBehavior__sv_instance = GDIndividualAnimationBehavior__new_0();
    return 0;
}
GDIndividualAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDIndividualAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDIndividualAnimationBehavior__initFields(this);
}
GDIndividualAnimationBehavior__new_0 :: proc() -> i64 {
    GDIndividualAnimationBehavior__clinit();
    this := jnew(jcid_GDIndividualAnimationBehavior, jsize_GDIndividualAnimationBehavior);
    GDIndividualAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDIndividualAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    GDIndividualAnimationBehavior__clinit();
        { return GDIndividualAnimationBehavior__sget_instance(); }
    return 0;
}
GDIndividualAnimationBehavior__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
        for {
            l_indexedAnimation: i64 = jr_aget(l_initIndexedAnimationInterfaceArray, jgetf_animation(l_gdObject));
            if jexc != 0 { break; }
            l_indexedAnimationBehavior: i64 = jm_getAnimationBehavior_0(l_indexedAnimation);
            if jexc != 0 { break; }
            if jt(jb(jt(jb(jgetf_loopTotal(l_indexedAnimationBehavior) < 0)) || jt(jnot(jm_isLastFrame_0(l_indexedAnimation))))) {
                jsetf_elapsedTime(l_indexedAnimationBehavior, jladd(jgetf_elapsedTime(l_indexedAnimationBehavior), l_timeDelta));
                if jt(jb(jgetf_elapsedTime(l_indexedAnimationBehavior) > (jldiv(jgetf_frameDelayTime(l_indexedAnimationBehavior), jr_iabs(jgetf_timeScale(l_gdObject)))))) {
                    jsetf_elapsedTime(l_indexedAnimationBehavior, 0);
                    if jt(jb(jgetf_timeScale(l_gdObject) > 0)) {
                        jm_nextFrame_0(l_indexedAnimation);
                        if jexc != 0 { break; }
                    } else {
                        jm_previousFrame_0(l_indexedAnimation);
                        if jexc != 0 { break; }
                    }
                }
            }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_put_4(GDIndividualAnimationBehavior__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jr_str("animate"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

