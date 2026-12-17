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
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.string.CommonStrings

// jclass GDSingleAnimationBehavior extends GDAnimationBehaviorBase
// jfield GDSingleAnimationBehavior elapsedTime
GDSingleAnimationBehavior__sinit: i64 = 0;
GDSingleAnimationBehavior__sv_instance: i64 = 0;
GDSingleAnimationBehavior__sget_instance :: proc() -> i64 { GDSingleAnimationBehavior__clinit(); return GDSingleAnimationBehavior__sv_instance; }
GDSingleAnimationBehavior__sset_instance :: proc(v: i64) -> i64 { GDSingleAnimationBehavior__clinit(); GDSingleAnimationBehavior__sv_instance = v; return v; }
GDSingleAnimationBehavior__clinit :: proc() -> i64 {
    if GDSingleAnimationBehavior__sinit != 0 { return 0; }
    GDSingleAnimationBehavior__sinit = 1;
    GDAnimationBehaviorBase__clinit();
    GDSingleAnimationBehavior__sv_instance = GDSingleAnimationBehavior__new_0();
    return 0;
}
GDSingleAnimationBehavior__initFields :: proc(this: i64) -> i64 {
    GDSingleAnimationBehavior__uset_elapsedTime(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GDSingleAnimationBehavior__init_0 :: proc(this: i64) -> i64 {
    GDAnimationBehaviorBase__init_0(this);
    if jexc != 0 { return 0; }
    return GDSingleAnimationBehavior__initFields(this);
}
GDSingleAnimationBehavior__new_0 :: proc() -> i64 {
    GDSingleAnimationBehavior__clinit();
    this := jnew(jcid_GDSingleAnimationBehavior, jsize_GDSingleAnimationBehavior);
    GDSingleAnimationBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDSingleAnimationBehavior__s_getInstance_0 :: proc() -> i64 {
    GDSingleAnimationBehavior__clinit();
        { return GDSingleAnimationBehavior__sget_instance(); }
    return 0;
}
GDSingleAnimationBehavior__m_animate_3 :: proc(this: i64, p_gdObject: i64, p_initIndexedAnimationInterfaceArray: i64, p_timeDelta: i64) -> i64 {
    l_gdObject: i64 = p_gdObject;
    l_initIndexedAnimationInterfaceArray: i64 = p_initIndexedAnimationInterfaceArray;
    l_timeDelta: i64 = p_timeDelta;
        for {
            GDSingleAnimationBehavior__uset_elapsedTime(this, jladd(GDSingleAnimationBehavior__uget_elapsedTime(this), l_timeDelta));
            if jt(jb(GDSingleAnimationBehavior__uget_elapsedTime(this) > 200)) {
                GDSingleAnimationBehavior__uset_elapsedTime(this, jlsub(GDSingleAnimationBehavior__uget_elapsedTime(this), 200));
                jm_nextFrame_0(jr_aget(l_initIndexedAnimationInterfaceArray, jgetf_animation(l_gdObject)));
                if jexc != 0 { break; }
            }
            break;
        }
        if jexc != 0 && (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            l_commonStrings: i64 = CommonStrings__s_getInstance_0();
            if jexc != 0 { return 0; }
            jm_put_4(GDSingleAnimationBehavior__uget_logUtil(this), jgetf_EXCEPTION(l_commonStrings), this, jr_str("animate"), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}

