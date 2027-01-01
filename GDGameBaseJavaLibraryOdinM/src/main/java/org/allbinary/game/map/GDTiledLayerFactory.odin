/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// jpackage org.allbinary.game.map
// jimport javax.microedition.lcdui.Image
// jimport javax.microedition.lcdui.game.TiledLayer
// jimport org.allbinary.game.layer.AllBinaryTiledLayer
// jimport org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
// jimport org.mapeditor.core.TileLayer
// jimport org.mapeditor.core.TiledMap

// jclass GDTiledLayerFactory extends Object implements AllBinaryTiledLayerFactoryInterface
// jfield GDTiledLayerFactory tileLayer map tileSetImage debugColor useAsMiniAllBinaryTiledLayerLateInit
// jref GDTiledLayerFactory tileLayer map tileSetImage debugColor useAsMiniAllBinaryTiledLayerLateInit
GDTiledLayerFactory__sinit: i64 = 0;
GDTiledLayerFactory__clinit :: proc() -> i64 {
    if GDTiledLayerFactory__sinit != 0 { return jr_classInitAgain(GDTiledLayerFactory__sinit, "org.allbinary.game.map.GDTiledLayerFactory"); }
    GDTiledLayerFactory__sinit = 1;
    Object__clinit();
    if jexc != 0 { GDTiledLayerFactory__sinit = 2; }
    return 0;
}
GDTiledLayerFactory__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDTiledLayerFactory__init_5 :: proc(this: i64, p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_debugColor: i64) -> i64 {
    l_tileLayer: i64 = p_tileLayer;
    l_cellTypeIdToGeographicMapCellType: i64 = p_cellTypeIdToGeographicMapCellType;
    l_map: i64 = p_map;
    l_tileSetImage: i64 = p_tileSetImage;
    l_debugColor: i64 = p_debugColor;
    Object__init_0(this);
    if jexc != 0 { return 0; }
    GDTiledLayerFactory__initFields(this);
    jfm := jr_enter();
        GDTiledLayerFactory__uset_tileLayer(this, l_tileLayer);
        jr_tpop(jfm);
        GDTiledLayerFactory__uset_map(this, l_map);
        jr_tpop(jfm);
        GDTiledLayerFactory__uset_tileSetImage(this, l_tileSetImage);
        jr_tpop(jfm);
        GDTiledLayerFactory__uset_debugColor(this, l_debugColor);
        jr_tpop(jfm);
    return 0;
}
GDTiledLayerFactory__new_5 :: proc(p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_debugColor: i64) -> i64 {
    if GDTiledLayerFactory__sinit != 1 { GDTiledLayerFactory__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDTiledLayerFactory, jsize_GDTiledLayerFactory);
    GDTiledLayerFactory__init_5(this, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_debugColor);
    if jexc != 0 { return 0; }
    return this;
}
GDTiledLayerFactory__m_getInstance_2 :: proc(this: i64, p_raceTrackInfo: i64, p_raceTrackData: i64) -> i64 {
    l_raceTrackInfo: i64 = p_raceTrackInfo;
    l_raceTrackData: i64 = p_raceTrackData;
    jfm := jr_enter();
    jbody: {
        GDTiledLayerFactory__uset_useAsMiniAllBinaryTiledLayerLateInit(this, (jx(PlacementAllBinaryJ2METiledLayer__new_4((jx(jm_getAt_1((jx(SmallIntegerSingletonFactory__s_getInstance_0()) or_break jbody), (-1))) or_break jbody), (jx(TiledLayer__new_5((jx(jm_getWidth_0(GDTiledLayerFactory__uget_map(this))) or_break jbody), (jx(jm_getHeight_0(GDTiledLayerFactory__uget_map(this))) or_break jbody), GDTiledLayerFactory__uget_tileSetImage(this), ((jx(jm_getTileWidth_0(GDTiledLayerFactory__uget_map(this))) or_break jbody)), ((jx(jm_getTileHeight_0(GDTiledLayerFactory__uget_map(this))) or_break jbody)))) or_break jbody), (jx(jm_getMapArray_0(GDTiledLayerFactory__uget_tileLayer(this))) or_break jbody), (jx(jm_intValue_0(GDTiledLayerFactory__uget_debugColor(this))) or_break jbody))) or_break jbody));
        jr_tpop(jfm);
        { return jr_ret(GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit(this), jfm); }
    }
    return 0;
}
GDTiledLayerFactory__m_getMiniInstance_1 :: proc(this: i64, p_raceTrackData: i64) -> i64 {
    l_raceTrackData: i64 = p_raceTrackData;
    jfm := jr_enter();
        { return jr_ret(GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit(this), jfm); }
    return 0;
}

