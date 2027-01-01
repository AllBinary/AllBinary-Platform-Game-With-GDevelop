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
// jpackage org.allbinary.game.layer.behavior
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.util.BasicArrayList

// jclass DestroyOutsideBehavior extends GDBehavior
// jfield DestroyOutsideBehavior gdUtil
// jref DestroyOutsideBehavior gdUtil
DestroyOutsideBehavior__sinit: i64 = 0;
DestroyOutsideBehavior__clinit :: proc() -> i64 {
    if DestroyOutsideBehavior__sinit != 0 { return jr_classInitAgain(DestroyOutsideBehavior__sinit, "org.allbinary.game.layer.behavior.DestroyOutsideBehavior"); }
    DestroyOutsideBehavior__sinit = 1;
    GDBehavior__clinit();
    if jexc != 0 { DestroyOutsideBehavior__sinit = 2; }
    return 0;
}
DestroyOutsideBehavior__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    DestroyOutsideBehavior__uset_gdUtil(this, GDUtil__s_getInstance_0());
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    return 0;
}
DestroyOutsideBehavior__init_0 :: proc(this: i64) -> i64 {
    GDBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return DestroyOutsideBehavior__initFields(this);
}
DestroyOutsideBehavior__new_0 :: proc() -> i64 {
    if DestroyOutsideBehavior__sinit != 1 { DestroyOutsideBehavior__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_DestroyOutsideBehavior, jsize_DestroyOutsideBehavior);
    DestroyOutsideBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
DestroyOutsideBehavior__m_process_3 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
        { return jr_tv(jm_process_4(this, l_gameLayerList, l_index, l_graphics, jd(0.0)), jfm); }
    return 0;
}
DestroyOutsideBehavior__m_process_4 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64, p_border: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
    l_border: i64 = p_border;
    jfm := jr_enter();
    jbody: {
        { return jr_tv(jm_process_6(this, l_gameLayerList, l_index, l_graphics, l_border, (jx(jm_SceneWindowWidth_0(this)) or_break jbody), (jx(jm_SceneWindowHeight_0(this)) or_break jbody)), jfm); }
    }
    return 0;
}
DestroyOutsideBehavior__m_process_6 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64, p_border: i64, p_sceneWidth: i64, p_sceneHeight: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
    l_border: i64 = p_border;
    l_sceneWidth: i64 = p_sceneWidth;
    l_sceneHeight: i64 = p_sceneHeight;
    jfm := jr_enter();
    jbody: {
        l_gameLayer: i64 = jr_own(jm_get_1(l_gameLayerList, l_index)); defer jr_ldrop(&l_gameLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jr_own(jgetf_gdObject(l_gameLayer)); defer jr_ldrop(&l_gdObject);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_gdObject == 0)), jfm) {
            { return 0; }
        }
        if jr_tv(jt(jb(jf((jx(jl2d(jgetf_xP(l_gdObject))) or_break jbody)) > jf(jd(jf(jl2d(ji(l_sceneWidth + (jx(jm_Width_1(l_gdObject, l_graphics)) or_break jbody)))) + jf(l_border))))), jfm) {
            { return 1; }
        }
        if jr_tv(jt(jb(jf((jx(jl2d(jgetf_yP(l_gdObject))) or_break jbody)) > jf(jd(jf(jl2d(ji(l_sceneHeight + (jx(jm_Height_1(l_gdObject, l_graphics)) or_break jbody)))) + jf(l_border))))), jfm) {
            { return 1; }
        }
        if jr_tv(jt(jb(jf(jl2d(ji((jx(jgetf_yP(l_gdObject)) or_break jbody) + (jx(jm_Height_1(l_gdObject, l_graphics)) or_break jbody)))) < jf(jd(-jf(l_border))))), jfm) {
            { return 1; }
        }
        if jr_tv(jt(jb(jf(jl2d(ji((jx(jgetf_xP(l_gdObject)) or_break jbody) + (jx(jm_Width_1(l_gdObject, l_graphics)) or_break jbody)))) < jf(jd(-jf(l_border))))), jfm) {
            { return 1; }
        }
        { return 0; }
    }
    return 0;
}
DestroyOutsideBehavior__m_SceneWindowWidth_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_SceneWindowWidth_0(DestroyOutsideBehavior__uget_gdUtil(this)), jfm); }
    return 0;
}
DestroyOutsideBehavior__m_SceneWindowHeight_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_tv(jm_SceneWindowHeight_0(DestroyOutsideBehavior__uget_gdUtil(this)), jfm); }
    return 0;
}

