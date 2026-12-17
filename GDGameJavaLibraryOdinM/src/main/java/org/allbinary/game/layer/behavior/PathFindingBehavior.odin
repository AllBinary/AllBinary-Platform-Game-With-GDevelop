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
// jpackage org.allbinary.game.layer.behavior
// jimport javax.microedition.lcdui.Graphics
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.PathFindingLayerInterface
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.util.BasicArrayList

// jclass PathFindingBehavior extends GDBehavior
PathFindingBehavior__sinit: i64 = 0;
PathFindingBehavior__sv_instance: i64 = 0;
PathFindingBehavior__sget_instance :: proc() -> i64 { PathFindingBehavior__clinit(); return PathFindingBehavior__sv_instance; }
PathFindingBehavior__sset_instance :: proc(v: i64) -> i64 { PathFindingBehavior__clinit(); PathFindingBehavior__sv_instance = v; return v; }
PathFindingBehavior__clinit :: proc() -> i64 {
    if PathFindingBehavior__sinit != 0 { return 0; }
    PathFindingBehavior__sinit = 1;
    GDBehavior__clinit();
    PathFindingBehavior__sv_instance = PathFindingBehavior__new_0();
    return 0;
}
PathFindingBehavior__initFields :: proc(this: i64) -> i64 {
    return 0;
}
PathFindingBehavior__s_getInstance_0 :: proc() -> i64 {
    PathFindingBehavior__clinit();
        { return PathFindingBehavior__sget_instance(); }
    return 0;
}
PathFindingBehavior__init_0 :: proc(this: i64) -> i64 {
    GDBehavior__init_0(this);
    if jexc != 0 { return 0; }
    PathFindingBehavior__initFields(this);
    return 0;
}
PathFindingBehavior__new_0 :: proc() -> i64 {
    PathFindingBehavior__clinit();
    this := jnew(jcid_PathFindingBehavior, jsize_PathFindingBehavior);
    PathFindingBehavior__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
PathFindingBehavior__m_process_3 :: proc(this: i64, p_gameLayerList: i64, p_index: i64, p_graphics: i64) -> i64 {
    l_gameLayerList: i64 = p_gameLayerList;
    l_index: i64 = p_index;
    l_graphics: i64 = p_graphics;
        l_gameLayer: i64 = jm_get_1(l_gameLayerList, l_index);
        if jexc != 0 { return 0; }
        l_gdObject: i64 = jgetf_gdObject(l_gameLayer);
        if jt(jb(l_gdObject == 0)) {
            { return 0; }
        }
        { return 0; }
    return 0;
}
PathFindingBehavior__m_setTarget_4 :: proc(this: i64, p_sourceGameLayer: i64, p_targetGameLayer: i64, p_x: i64, p_y: i64) -> i64 {
    l_sourceGameLayer: i64 = p_sourceGameLayer;
    l_targetGameLayer: i64 = p_targetGameLayer;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        jm_setAllBinaryGameLayerManager_1(l_targetGameLayer, jgetf_allBinaryGameLayerManagerP(l_sourceGameLayer));
        if jexc != 0 { return 0; }
        l_pathFindingLayerInterface: i64 = (l_sourceGameLayer);
        jm_setTarget_1(l_pathFindingLayerInterface, l_targetGameLayer);
        if jexc != 0 { return 0; }
    return 0;
}

