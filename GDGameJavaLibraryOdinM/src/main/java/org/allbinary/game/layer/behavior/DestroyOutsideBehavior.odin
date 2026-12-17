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
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.util.BasicArrayList

// jclass DestroyOutsideBehavior extends GDBehavior
// jfield DestroyOutsideBehavior gameTickDisplayInfoSingleton
DestroyOutsideBehavior__sinit: i64 = 0;
DestroyOutsideBehavior__clinit :: proc() -> i64 {
    if DestroyOutsideBehavior__sinit != 0 { return 0; }
    DestroyOutsideBehavior__sinit = 1;
    GDBehavior__clinit();
    return 0;
}
DestroyOutsideBehavior__initFields :: proc(this: i64) -> i64 {
    DestroyOutsideBehavior__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    return 0;
}
DestroyOutsideBehavior__init_0 :: proc(this: i64) -> i64 {
    GDBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return DestroyOutsideBehavior__initFields(this);
}
DestroyOutsideBehavior__new_0 :: proc() -> i64 {
    DestroyOutsideBehavior__clinit();
    this := jnew(jcid_DestroyOutsideBehavior, jsize_DestroyOutsideBehavior);
    DestroyOutsideBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
DestroyOutsideBehavior__m_process_3 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
        l_gameLayer: i64 = jm_get_1(l_gameLayerList, l_index);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
        if jt(jb(l_gdObject == 0)) {
            { return 0; }
        }
        if jt(jb(jgetf_xP(l_gdObject) > ji(jm_SceneWindowWidth_0(this) + jm_Width_1(l_gdObject, l_graphics)))) {
            { return 1; }
        }
        if jt(jb(jgetf_yP(l_gdObject) > ji(jm_SceneWindowHeight_0(this) + jm_Width_1(l_gdObject, l_graphics)))) {
            { return 1; }
        }
        if jt(jb(jgetf_yP(l_gdObject) < ji(0 - jm_Width_1(l_gdObject, l_graphics)))) {
            { return 1; }
        }
        if jt(jb(jgetf_xP(l_gdObject) < ji(0 - jm_Height_1(l_gdObject, l_graphics)))) {
            { return 1; }
        }
        { return 0; }
    return 0;
}
DestroyOutsideBehavior__m_SceneWindowWidth_0 :: proc(this: i64) -> i64 {
        { return jm_getLastWidth_0(DestroyOutsideBehavior__uget_gameTickDisplayInfoSingleton(this)); }
    return 0;
}
DestroyOutsideBehavior__m_SceneWindowHeight_0 :: proc(this: i64) -> i64 {
        { return jm_getLastHeight_0(DestroyOutsideBehavior__uget_gameTickDisplayInfoSingleton(this)); }
    return 0;
}

