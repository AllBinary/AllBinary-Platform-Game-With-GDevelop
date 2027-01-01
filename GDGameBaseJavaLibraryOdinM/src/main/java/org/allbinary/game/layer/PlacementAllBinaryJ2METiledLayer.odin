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
// jimport javax.microedition.lcdui.Graphics
// jimport javax.microedition.lcdui.game.TiledLayer
// jimport org.allbinary.graphics.color.BasicColorFactory

// jclass PlacementAllBinaryJ2METiledLayer extends AllBinaryJ2METiledLayer
// jfield PlacementAllBinaryJ2METiledLayer colorArray
// jref PlacementAllBinaryJ2METiledLayer colorArray
PlacementAllBinaryJ2METiledLayer__sinit: i64 = 0;
PlacementAllBinaryJ2METiledLayer__clinit :: proc() -> i64 {
    if PlacementAllBinaryJ2METiledLayer__sinit != 0 { return jr_classInitAgain(PlacementAllBinaryJ2METiledLayer__sinit, "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer"); }
    PlacementAllBinaryJ2METiledLayer__sinit = 1;
    AllBinaryJ2METiledLayer__clinit();
    if jexc != 0 { PlacementAllBinaryJ2METiledLayer__sinit = 2; }
    return 0;
}
PlacementAllBinaryJ2METiledLayer__initFields :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
    PlacementAllBinaryJ2METiledLayer__uset_colorArray(this, jr_arrayOf([]i64{(jx(jm_intValue_0((jx(jgetf_RED(BasicColorFactory__s_getInstance_0())) or_break jbody))) or_break jbody), (jx(jm_intValue_0((jx(jgetf_GREEN(BasicColorFactory__s_getInstance_0())) or_break jbody))) or_break jbody), (jx(jm_intValue_0((jx(jgetf_YELLOW(BasicColorFactory__s_getInstance_0())) or_break jbody))) or_break jbody), jm_intValue_0((jx(jgetf_BLUE(BasicColorFactory__s_getInstance_0())) or_break jbody))}));
    jr_tpop(jfm);
    if jexc != 0 { return 0; }
    }
    return 0;
}
PlacementAllBinaryJ2METiledLayer__init_4 :: proc(this: i64, p_dataId: i64, p_tiledLayer: i64, p_i_Map2DArray: i64, p_debugColor: i64) -> i64 {
    l_dataId: i64 = p_dataId;
    l_tiledLayer: i64 = p_tiledLayer;
    l_i_Map2DArray: i64 = p_i_Map2DArray;
    l_debugColor: i64 = p_debugColor;
    jfm := jr_enter();
        AllBinaryJ2METiledLayer__init_4(this, l_dataId, l_tiledLayer, l_i_Map2DArray, l_debugColor);
        if jexc != 0 { return 0; }
        PlacementAllBinaryJ2METiledLayer__initFields(this);
        if jexc != 0 { return 0; }
        jr_tpop(jfm);
    return 0;
}
PlacementAllBinaryJ2METiledLayer__new_4 :: proc(p_dataId: i64, p_tiledLayer: i64, p_i_Map2DArray: i64, p_debugColor: i64) -> i64 {
    if PlacementAllBinaryJ2METiledLayer__sinit != 1 { PlacementAllBinaryJ2METiledLayer__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_PlacementAllBinaryJ2METiledLayer, jsize_PlacementAllBinaryJ2METiledLayer);
    PlacementAllBinaryJ2METiledLayer__init_4(this, p_dataId, p_tiledLayer, p_i_Map2DArray, p_debugColor);
    if jexc != 0 { return 0; }
    return this;
}
PlacementAllBinaryJ2METiledLayer__m_setPosition_3 :: proc(this: i64, p_x: i64, p_y: i64, p_z: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    l_z: i64 = p_z;
    jfm := jr_enter();
        AllBinaryJ2METiledLayer__m_setPosition_3(this, l_x, l_y, l_z);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
PlacementAllBinaryJ2METiledLayer__m_paint_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    jfm := jr_enter();
        AllBinaryJ2METiledLayer__m_paint_1(this, l_graphics);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    return 0;
}
PlacementAllBinaryJ2METiledLayer__m_paintPlacementDebug_1 :: proc(this: i64, p_graphics: i64) -> i64 {
    l_graphics: i64 = p_graphics;
    return 0;
}

