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
GDTiledLayerFactory__sinit: i64 = 0;
GDTiledLayerFactory__clinit :: proc() -> i64 {
    if GDTiledLayerFactory__sinit != 0 { return 0; }
    GDTiledLayerFactory__sinit = 1;
    Object__clinit();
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
        GDTiledLayerFactory__uset_tileLayer(this, l_tileLayer);
        GDTiledLayerFactory__uset_map(this, l_map);
        GDTiledLayerFactory__uset_tileSetImage(this, l_tileSetImage);
        GDTiledLayerFactory__uset_debugColor(this, l_debugColor);
    return 0;
}
GDTiledLayerFactory__new_5 :: proc(p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_debugColor: i64) -> i64 {
    GDTiledLayerFactory__clinit();
    this := jnew(jcid_GDTiledLayerFactory, jsize_GDTiledLayerFactory);
    GDTiledLayerFactory__init_5(this, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_debugColor);
    if jexc != 0 { return 0; }
    return this;
}
GDTiledLayerFactory__m_getInstance_2 :: proc(this: i64, p_raceTrackInfo: i64, p_raceTrackData: i64) -> i64 {
    l_raceTrackInfo: i64 = p_raceTrackInfo;
    l_raceTrackData: i64 = p_raceTrackData;
        GDTiledLayerFactory__uset_useAsMiniAllBinaryTiledLayerLateInit(this, PlacementAllBinaryJ2METiledLayer__new_4(jm_getAt_1(SmallIntegerSingletonFactory__s_getInstance_0(), (-1)), TiledLayer__new_5(jm_getWidth_0(GDTiledLayerFactory__uget_map(this)), jm_getHeight_0(GDTiledLayerFactory__uget_map(this)), GDTiledLayerFactory__uget_tileSetImage(this), ji((jm_getTileWidth_0(GDTiledLayerFactory__uget_map(this)))), ji((jm_getTileHeight_0(GDTiledLayerFactory__uget_map(this))))), jm_getMapArray_0(GDTiledLayerFactory__uget_tileLayer(this)), jm_intValue_0(GDTiledLayerFactory__uget_debugColor(this))));
        if jexc != 0 { return 0; }
        { return GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit(this); }
    return 0;
}
GDTiledLayerFactory__m_getMiniInstance_1 :: proc(this: i64, p_raceTrackData: i64) -> i64 {
    l_raceTrackData: i64 = p_raceTrackData;
        { return GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit(this); }
    return 0;
}

