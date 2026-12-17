/*
 * 
 *Copyright (c) 2006 All Binary 
 *All Rights Reserved. 
 *Don't Duplicate or Distributed. 
 *Trade Secret Information 
 *For Internal Use Only 
 *Confidential 
 *Unpublished 
 * 
 *Created By: Travis Berthelot 
 *Date: August 6, 2006 
 * 
 * 
 *Modified By         When       ? 
 *  
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.map
// jimport javax.microedition.lcdui.Image
// jimport javax.microedition.lcdui.game.TiledLayer
// jimport org.allbinary.game.configuration.feature.Features
// jimport org.allbinary.game.layer.AllBinaryJ2METiledLayer
// jimport org.allbinary.game.layer.AllBinaryTiledLayer
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.graphics.opengles.OpenGLFeatureFactory
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
// jimport org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
// jimport org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
// jimport org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
// jimport org.allbinary.media.graphics.geography.map.racetrack.CustomMapGeneratorBaseFactory
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap
// jimport org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.mapeditor.core.Animation
// jimport org.mapeditor.core.Frame
// jimport org.mapeditor.core.Tile
// jimport org.mapeditor.core.TileLayer
// jimport org.mapeditor.core.TileSet
// jimport org.mapeditor.core.TiledMap

// jclass GDGeographicMap extends RaceTrackGeographicMap
// jfield GDGeographicMap map animationTileIndexArray startTimeFrameArray currentFrameArray animationArray
GDGeographicMap__sinit: i64 = 0;
GDGeographicMap__clinit :: proc() -> i64 {
    if GDGeographicMap__sinit != 0 { return 0; }
    GDGeographicMap__sinit = 1;
    RaceTrackGeographicMap__clinit();
    return 0;
}
GDGeographicMap__initFields :: proc(this: i64) -> i64 {
    return 0;
}
GDGeographicMap__init_10 :: proc(this: i64, p_tiledLayerFactoryInterface: i64, p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_geographicMapCellTypeFactory: i64, p_foregroundColor: i64, p_backgroundColor: i64, p_debugColor: i64, p_customMapGeneratorBaseFactory: i64) -> i64 {
    l_tiledLayerFactoryInterface: i64 = p_tiledLayerFactoryInterface;
    l_tileLayer: i64 = p_tileLayer;
    l_cellTypeIdToGeographicMapCellType: i64 = p_cellTypeIdToGeographicMapCellType;
    l_map: i64 = p_map;
    l_tileSetImage: i64 = p_tileSetImage;
    l_geographicMapCellTypeFactory: i64 = p_geographicMapCellTypeFactory;
    l_foregroundColor: i64 = p_foregroundColor;
    l_backgroundColor: i64 = p_backgroundColor;
    l_debugColor: i64 = p_debugColor;
    l_customMapGeneratorBaseFactory: i64 = p_customMapGeneratorBaseFactory;
        RaceTrackGeographicMap__init_7(this, RaceTrackInfo__new_8(jm_getAt_1(SmallIntegerSingletonFactory__s_getInstance_0(), jm_getId_0(l_tileLayer)), jm_toString_0(jm_getAt_1(SmallIntegerSingletonFactory__s_getInstance_0(), jm_getId_0(l_tileLayer))), RaceTrackFrictionProperties__new_2(0, 0), l_foregroundColor, l_backgroundColor, 0, 0, 0), RaceTrackData__new_7(jm_getAt_1(SmallIntegerSingletonFactory__s_getInstance_0(), 0), jm_getTileWidth_0(l_map), jm_getTileHeight_0(l_map), jidiv(jm_getTileWidth_0(l_map), 4), jidiv(jm_getTileHeight_0(l_map), 4), l_cellTypeIdToGeographicMapCellType, jm_getMapArray_0(l_tileLayer)), l_tiledLayerFactoryInterface, SimpleGeographicMapCellPositionFactory__new_0(), GeographicMapCellPositionBaseFactory__new_0(), l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory);
        if jexc != 0 { return 0; }
        GDGeographicMap__initFields(this);
        GDGeographicMap__uset_map(this, l_map);
        l_tileList: i64 = BasicArrayListD__new_0();
        if jexc != 0 { return 0; }
        jm_createAnimationTiles_1(this, l_tileList);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(l_tileList);
        if jexc != 0 { return 0; }
        GDGeographicMap__uset_animationTileIndexArray(this, jr_newArray(l_size));
        if jexc != 0 { return 0; }
        GDGeographicMap__uset_startTimeFrameArray(this, jr_newArray(l_size));
        if jexc != 0 { return 0; }
        GDGeographicMap__uset_currentFrameArray(this, jr_newArray(l_size));
        if jexc != 0 { return 0; }
        GDGeographicMap__uset_animationArray(this, jr_newArray(l_size));
        if jexc != 0 { return 0; }
        jm_setAnimations_1(this, l_tileList);
        if jexc != 0 { return 0; }
    return 0;
}
GDGeographicMap__new_10 :: proc(p_tiledLayerFactoryInterface: i64, p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_geographicMapCellTypeFactory: i64, p_foregroundColor: i64, p_backgroundColor: i64, p_debugColor: i64, p_customMapGeneratorBaseFactory: i64) -> i64 {
    GDGeographicMap__clinit();
    this := jnew(jcid_GDGeographicMap, jsize_GDGeographicMap);
    GDGeographicMap__init_10(this, p_tiledLayerFactoryInterface, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_geographicMapCellTypeFactory, p_foregroundColor, p_backgroundColor, p_debugColor, p_customMapGeneratorBaseFactory);
    if jexc != 0 { return 0; }
    return this;
}
GDGeographicMap__m_getMap_0 :: proc(this: i64) -> i64 {
        { return GDGeographicMap__uget_map(this); }
    return 0;
}
GDGeographicMap__m_createAnimationTiles_1 :: proc(this: i64, p_tileList: i64) -> i64 {
    l_tileList: i64 = p_tileList;
        l_tileSetList: i64 = jm_getTileSets_0(GDGeographicMap__uget_map(this));
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(l_tileSetList);
        if jexc != 0 { return 0; }
        if jt(jb(l_size > 0)) {
            l_tileSet: i64 = 0;
            l_tile: i64 = 0;
            l_animation: i64 = 0;
            l_tileCount: i64 = 0;
            if true {
                l_index: i64 = 0;
                jfirst_N68035 := true;
                for {
                    if !jfirst_N68035 {
                        l_index = ji(l_index + 1);
                    }
                    jfirst_N68035 = false;
                    if !jt(jb(l_index < l_size)) { break; }
                l_tileSet = jm_get_1(l_tileSetList, l_index);
                if jexc != 0 { break; }
                l_tileCount = jm_getTilecount_0(l_tileSet);
                if jexc != 0 { break; }
                if true {
                    l_index2: i64 = 0;
                    jfirst_N68132 := true;
                    for {
                        if !jfirst_N68132 {
                            l_index2 = ji(l_index2 + 1);
                        }
                        jfirst_N68132 = false;
                        if !jt(jb(l_index2 < l_tileCount)) { break; }
                    l_tile = jm_getTile_1(l_tileSet, l_index2);
                    if jexc != 0 { break; }
                    l_animation = jm_getAnimation_0(l_tile);
                    if jexc != 0 { break; }
                    if jt(jb(l_animation != Animation__sget_NULL_ANIMATION())) {
                        jm_add_1(l_tileList, l_tile);
                        if jexc != 0 { break; }
                    }
                    }
                }
                if jexc != 0 { break; }
                }
            }
            if jexc != 0 { return 0; }
        }
    return 0;
}
GDGeographicMap__m_setAnimations_1 :: proc(this: i64, p_tileList: i64) -> i64 {
    l_tileList: i64 = p_tileList;
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            { return 0; }
        }
        l_size: i64 = jm_size_0(l_tileList);
        if jexc != 0 { return 0; }
        l_animationTileIndex: i64 = 0;
        l_CREATING_ANIMATION_TILE: i64 = jr_str("Creating AnimationTile: ");
        l_tile: i64 = 0;
        l_animation: i64 = 0;
        l_allBinaryJ2METiledLayer: i64 = jm_getAllBinaryTiledLayer_0(this);
        if jexc != 0 { return 0; }
        l_tiledLayer: i64 = jm_getTiledLayer_0(l_allBinaryJ2METiledLayer);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N68932 := true;
            for {
                if !jfirst_N68932 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68932 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_tile = jm_get_1(l_tileList, l_index);
            if jexc != 0 { break; }
            l_animationTileIndex = jm_createAnimatedTile_1(l_tiledLayer, jm_getId_0(l_tile));
            if jexc != 0 { break; }
            jm_putF_3(GDGeographicMap__uget_logUtil(this), jr_concat(l_CREATING_ANIMATION_TILE, jr_strOfLong(l_animationTileIndex)), this, jgetf_PROCESS(GDGeographicMap__uget_commonStrings(this)));
            if jexc != 0 { break; }
            l_animation = jm_getAnimation_0(l_tile);
            jr_aset(GDGeographicMap__uget_animationArray(this), l_index, l_animation);
            if jexc != 0 { break; }
            jr_aset(GDGeographicMap__uget_animationTileIndexArray(this), l_index, l_animationTileIndex);
            if jexc != 0 { break; }
            jm_updateCells_3(l_allBinaryJ2METiledLayer, jm_getMapArray_0((jm_getLayer_1(GDGeographicMap__uget_map(this), 0))), jm_getTileid_0((jm_get_1(jm_getFrame_0(l_animation), 0))), l_animationTileIndex);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGeographicMap__m_update_0 :: proc(this: i64) -> i64 {
        l_features: i64 = Features__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = OpenGLFeatureFactory__s_getInstance_0();
        if jexc != 0 { return 0; }
        if jt(jb(jt(jm_isFeature_1(l_features, jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory))) || jt(jm_isFeature_1(l_features, jgetf_OPENGL_3D(l_openGLFeatureFactory))))) {
            { return 0; }
        }
        l_startTime: i64 = jgetf_startTime(GameTickTimeDelayHelperFactory__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(GDGeographicMap__uget_animationArray(this));
        l_animation: i64 = 0;
        l_frame: i64 = 0;
        l_tiledLayer: i64 = jm_getTiledLayer_0((jm_getAllBinaryTiledLayer_0(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N69887 := true;
            for {
                if !jfirst_N69887 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69887 = false;
                if !jt(jb(l_index < l_size)) { break; }
            l_animation = jr_aget(GDGeographicMap__uget_animationArray(this), l_index);
            if jexc != 0 { break; }
            l_frame = jm_get_1(jm_getFrame_0(l_animation), jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index));
            if jexc != 0 { break; }
            if jt(jb(jlsub(l_startTime, jr_aget(GDGeographicMap__uget_startTimeFrameArray(this), l_index)) > jm_getDuration_0(l_frame))) {
                jr_aset(GDGeographicMap__uget_startTimeFrameArray(this), l_index, l_startTime);
                if jexc != 0 { break; }
                jm_setAnimatedTile_2(l_tiledLayer, jr_aget(GDGeographicMap__uget_animationTileIndexArray(this), l_index), jm_getTileid_0(l_frame));
                if jexc != 0 { break; }
                if jt(jb(ji(jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index) + 1) < jm_size_0(jm_getFrame_0(l_animation)))) {
                    jr_aset(GDGeographicMap__uget_currentFrameArray(this), l_index, ji(jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index) + 1));
                    if jexc != 0 { break; }
                } else {
                    jr_aset(GDGeographicMap__uget_currentFrameArray(this), l_index, 0);
                    if jexc != 0 { break; }
                }
            }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GDGeographicMap__m_reset_0 :: proc(this: i64) -> i64 {
        l_allBinaryTiledLayer: i64 = jm_getAllBinaryTiledLayer_0(this);
        if jexc != 0 { return 0; }
        l_lastHeight: i64 = jm_getLastHeight_0(GameTickDisplayInfoSingleton__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_y: i64 = ji(ji(0 - l_lastHeight) + jm_getHeight_0(l_allBinaryTiledLayer));
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_allBinaryTiledLayer, 0, ji(0 - l_y), jm_getZP_0(l_allBinaryTiledLayer));
        if jexc != 0 { return 0; }
    return 0;
}
GDGeographicMap__m_getCellPositionAtXY_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_allBinaryTiledLayer: i64 = jm_getAllBinaryTiledLayer_0(this);
        if jexc != 0 { return 0; }
        { return RaceTrackGeographicMap__m_getCellPositionAtXY_2(this, ji(l_x + jm_getXP_0(l_allBinaryTiledLayer)), ji(l_y + jm_getYP_0(l_allBinaryTiledLayer))); }
    return 0;
}
GDGeographicMap__m_getCellPositionAtXYNoThrow_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_allBinaryTiledLayer: i64 = jm_getAllBinaryTiledLayer_0(this);
        if jexc != 0 { return 0; }
        { return RaceTrackGeographicMap__m_getCellPositionAtXYNoThrow_2(this, ji(l_x + jm_getXP_0(l_allBinaryTiledLayer)), ji(l_y + jm_getYP_0(l_allBinaryTiledLayer))); }
    return 0;
}

