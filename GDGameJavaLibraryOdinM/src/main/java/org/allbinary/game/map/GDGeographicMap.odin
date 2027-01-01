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
// jref GDGeographicMap map animationTileIndexArray startTimeFrameArray currentFrameArray animationArray
GDGeographicMap__sinit: i64 = 0;
GDGeographicMap__clinit :: proc() -> i64 {
    if GDGeographicMap__sinit != 0 { return jr_classInitAgain(GDGeographicMap__sinit, "org.allbinary.game.map.GDGeographicMap"); }
    GDGeographicMap__sinit = 1;
    RaceTrackGeographicMap__clinit();
    if jexc != 0 { GDGeographicMap__sinit = 2; }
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
    jfm := jr_enter();
    jbody: {
        RaceTrackGeographicMap__init_7(this, (jx(RaceTrackInfo__new_8((jx(jm_getAt_1((jx(SmallIntegerSingletonFactory__s_getInstance_0()) or_break jbody), (jx(jm_getId_0(l_tileLayer)) or_break jbody))) or_break jbody), (jx(jm_toString_0((jx(jm_getAt_1((jx(SmallIntegerSingletonFactory__s_getInstance_0()) or_break jbody), (jx(jm_getId_0(l_tileLayer)) or_break jbody))) or_break jbody))) or_break jbody), (jx(RaceTrackFrictionProperties__new_2(0, 0)) or_break jbody), l_foregroundColor, l_backgroundColor, 0, 0, 0)) or_break jbody), (jx(RaceTrackData__new_7((jx(jm_getAt_1((jx(SmallIntegerSingletonFactory__s_getInstance_0()) or_break jbody), 0)) or_break jbody), (jx(jm_getTileWidth_0(l_map)) or_break jbody), (jx(jm_getTileHeight_0(l_map)) or_break jbody), jidiv((jx(jm_getTileWidth_0(l_map)) or_break jbody), 4), jidiv((jx(jm_getTileHeight_0(l_map)) or_break jbody), 4), l_cellTypeIdToGeographicMapCellType, (jx(jm_getMapArray_0(l_tileLayer)) or_break jbody))) or_break jbody), l_tiledLayerFactoryInterface, (jx(SimpleGeographicMapCellPositionFactory__new_0()) or_break jbody), (jx(GeographicMapCellPositionBaseFactory__new_0()) or_break jbody), l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory);
        if jexc != 0 { return 0; }
        GDGeographicMap__initFields(this);
        jr_tpop(jfm);
        GDGeographicMap__uset_map(this, l_map);
        jr_tpop(jfm);
        l_tileList: i64 = jr_own(BasicArrayListD__new_0()); defer jr_ldrop(&l_tileList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_createAnimationTiles_1(this, l_tileList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(l_tileList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        GDGeographicMap__uset_animationTileIndexArray(this, (jx(jr_newArray(l_size)) or_break jbody));
        jr_tpop(jfm);
        GDGeographicMap__uset_startTimeFrameArray(this, (jx(jr_newArray(l_size)) or_break jbody));
        jr_tpop(jfm);
        GDGeographicMap__uset_currentFrameArray(this, (jx(jr_newArray(l_size)) or_break jbody));
        jr_tpop(jfm);
        GDGeographicMap__uset_animationArray(this, (jx(jr_newArrayR(l_size)) or_break jbody));
        jr_tpop(jfm);
        jm_setAnimations_1(this, l_tileList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGeographicMap__new_10 :: proc(p_tiledLayerFactoryInterface: i64, p_tileLayer: i64, p_cellTypeIdToGeographicMapCellType: i64, p_map: i64, p_tileSetImage: i64, p_geographicMapCellTypeFactory: i64, p_foregroundColor: i64, p_backgroundColor: i64, p_debugColor: i64, p_customMapGeneratorBaseFactory: i64) -> i64 {
    if GDGeographicMap__sinit != 1 { GDGeographicMap__clinit(); if jexc != 0 { return 0; } }
    this := jnew(jcid_GDGeographicMap, jsize_GDGeographicMap);
    GDGeographicMap__init_10(this, p_tiledLayerFactoryInterface, p_tileLayer, p_cellTypeIdToGeographicMapCellType, p_map, p_tileSetImage, p_geographicMapCellTypeFactory, p_foregroundColor, p_backgroundColor, p_debugColor, p_customMapGeneratorBaseFactory);
    if jexc != 0 { return 0; }
    return this;
}
GDGeographicMap__m_getMap_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
        { return jr_ret(GDGeographicMap__uget_map(this), jfm); }
    return 0;
}
GDGeographicMap__m_createAnimationTiles_1 :: proc(this: i64, p_tileList: i64) -> i64 {
    l_tileList: i64 = p_tileList;
    jfm := jr_enter();
    jbody: {
        l_tileSetList: i64 = jr_own(jm_getTileSets_0(GDGeographicMap__uget_map(this))); defer jr_ldrop(&l_tileSetList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jm_size_0(l_tileSetList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(l_size > 0)), jfm) {
            l_tileSet: i64 = 0; defer jr_ldrop(&l_tileSet);
            l_tile: i64 = 0; defer jr_ldrop(&l_tile);
            l_animation: i64 = 0; defer jr_ldrop(&l_animation);
            l_tileCount: i64 = 0;
            if true {
                l_index: i64 = 0; jr_tpop(jfm);
                jfirst_1 := true;
                for {
                    if !jfirst_1 {
                        l_index = ji(l_index + 1); jr_tpop(jfm);
                    }
                    jfirst_1 = false;
                    if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
                jr_lset(&l_tileSet, jm_get_1(l_tileSetList, l_index));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                l_tileCount = jm_getTilecount_0(l_tileSet);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if true {
                    l_index2: i64 = 0; jr_tpop(jfm);
                    jfirst_2 := true;
                    for {
                        if !jfirst_2 {
                            l_index2 = ji(l_index2 + 1); jr_tpop(jfm);
                        }
                        jfirst_2 = false;
                        if !jr_tv(jt(jb(l_index2 < l_tileCount)), jfm) { break; }
                    jr_lset(&l_tile, jm_getTile_1(l_tileSet, l_index2));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    jr_lset(&l_animation, jm_getAnimation_0(l_tile));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                    if jr_tv(jt(jb(l_animation != (jx(Animation__sget_NULL_ANIMATION()) or_break jbody))), jfm) {
                        jm_add_1(l_tileList, l_tile);
                        jr_tpop(jfm);
                        if jexc != 0 { return 0; }
                    }
                    }
                }
                }
            }
        }
    }
    return 0;
}
GDGeographicMap__m_setAnimations_1 :: proc(this: i64, p_tileList: i64) -> i64 {
    l_tileList: i64 = p_tileList;
    jfm := jr_enter();
    jbody: {
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = jr_own(OpenGLFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_openGLFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)) || jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_size: i64 = jm_size_0(l_tileList);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_animationTileIndex: i64 = 0;
        l_CREATING_ANIMATION_TILE: i64 = jr_own(jr_str("Creating AnimationTile: ")); defer jr_ldrop(&l_CREATING_ANIMATION_TILE);
        l_tile: i64 = 0; defer jr_ldrop(&l_tile);
        l_animation: i64 = 0; defer jr_ldrop(&l_animation);
        l_allBinaryJ2METiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0(this)); defer jr_ldrop(&l_allBinaryJ2METiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_tiledLayer: i64 = jr_own(jm_getTiledLayer_0(l_allBinaryJ2METiledLayer)); defer jr_ldrop(&l_tiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_3 := true;
            for {
                if !jfirst_3 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_3 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_tile, jm_get_1(l_tileList, l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            l_animationTileIndex = jm_createAnimatedTile_1(l_tiledLayer, (jx(jm_getId_0(l_tile)) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_putF_3(GDGeographicMap__uget_logUtil(this), jr_concat(l_CREATING_ANIMATION_TILE, jr_strOfLong(l_animationTileIndex)), this, (jx(jgetf_PROCESS(GDGeographicMap__uget_commonStrings(this))) or_break jbody));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDGeographicMap__uget_animationArray(this), l_index, jr_lset(&l_animation, (jx(jm_getAnimation_0(l_tile)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_aset(GDGeographicMap__uget_animationTileIndexArray(this), l_index, l_animationTileIndex);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jm_updateCells_3(l_allBinaryJ2METiledLayer, (jx(jm_getMapArray_0(((jx(jm_getLayer_1(GDGeographicMap__uget_map(this), 0)) or_break jbody)))) or_break jbody), (jx(jm_getTileid_0(((jx(jm_get_1((jx(jm_getFrame_0(l_animation)) or_break jbody), 0)) or_break jbody)))) or_break jbody), l_animationTileIndex);
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            }
        }
    }
    return 0;
}
GDGeographicMap__m_update_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_features: i64 = jr_own(Features__s_getInstance_0()); defer jr_ldrop(&l_features);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_openGLFeatureFactory: i64 = jr_own(OpenGLFeatureFactory__s_getInstance_0()); defer jr_ldrop(&l_openGLFeatureFactory);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if jr_tv(jt(jb(jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_2D_AND_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)) || jt((jx(jm_isFeature_1(l_features, (jx(jgetf_OPENGL_3D(l_openGLFeatureFactory)) or_break jbody))) or_break jbody)))), jfm) {
            { return 0; }
        }
        l_startTime: i64 = jgetf_startTime(GameTickTimeDelayHelperFactory__s_getInstance_0());
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(GDGeographicMap__uget_animationArray(this));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_animation: i64 = 0; defer jr_ldrop(&l_animation);
        l_frame: i64 = 0; defer jr_ldrop(&l_frame);
        l_tiledLayer: i64 = jr_own(jm_getTiledLayer_0(((jx(jm_getAllBinaryTiledLayer_0(this)) or_break jbody)))); defer jr_ldrop(&l_tiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0; jr_tpop(jfm);
            jfirst_4 := true;
            for {
                if !jfirst_4 {
                    l_index = ji(l_index + 1); jr_tpop(jfm);
                }
                jfirst_4 = false;
                if !jr_tv(jt(jb(l_index < l_size)), jfm) { break; }
            jr_lset(&l_animation, jr_aget(GDGeographicMap__uget_animationArray(this), l_index));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            jr_lset(&l_frame, jm_get_1(jm_getFrame_0(l_animation), (jx(jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index)) or_break jbody)));
            jr_tpop(jfm);
            if jexc != 0 { return 0; }
            if jr_tv(jt(jb(jlsub(l_startTime, (jx(jr_aget(GDGeographicMap__uget_startTimeFrameArray(this), l_index)) or_break jbody)) > (jx(jm_getDuration_0(l_frame)) or_break jbody))), jfm) {
                jr_aset(GDGeographicMap__uget_startTimeFrameArray(this), l_index, l_startTime);
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                jm_setAnimatedTile_2(l_tiledLayer, (jx(jr_aget(GDGeographicMap__uget_animationTileIndexArray(this), l_index)) or_break jbody), (jx(jm_getTileid_0(l_frame)) or_break jbody));
                jr_tpop(jfm);
                if jexc != 0 { return 0; }
                if jr_tv(jt(jb(ji((jx(jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index)) or_break jbody) + 1) < (jx(jm_size_0((jx(jm_getFrame_0(l_animation)) or_break jbody))) or_break jbody))), jfm) {
                    jr_aset(GDGeographicMap__uget_currentFrameArray(this), l_index, ji(jr_aget(GDGeographicMap__uget_currentFrameArray(this), l_index) + 1));
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                } else {
                    jr_aset(GDGeographicMap__uget_currentFrameArray(this), l_index, 0);
                    jr_tpop(jfm);
                    if jexc != 0 { return 0; }
                }
            }
            }
        }
    }
    return 0;
}
GDGeographicMap__m_reset_0 :: proc(this: i64) -> i64 {
    jfm := jr_enter();
    jbody: {
        l_allBinaryTiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0(this)); defer jr_ldrop(&l_allBinaryTiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_lastHeight: i64 = jm_getLastHeight_0((jx(GameTickDisplayInfoSingleton__s_getInstance_0()) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        l_y: i64 = ji(ji(0 - l_lastHeight) + jm_getHeight_0(l_allBinaryTiledLayer));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        jm_setPosition_3(l_allBinaryTiledLayer, 0, ji(0 - l_y), (jx(jm_getZP_0(l_allBinaryTiledLayer)) or_break jbody));
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
    }
    return 0;
}
GDGeographicMap__m_getCellPositionAtXY_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_allBinaryTiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0(this)); defer jr_ldrop(&l_allBinaryTiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(RaceTrackGeographicMap__m_getCellPositionAtXY_2(this, ji(l_x + (jx(jm_getXP_0(l_allBinaryTiledLayer)) or_break jbody)), ji(l_y + (jx(jm_getYP_0(l_allBinaryTiledLayer)) or_break jbody))), jfm); }
    }
    return 0;
}
GDGeographicMap__m_getCellPositionAtXYNoThrow_2 :: proc(this: i64, p_x: i64, p_y: i64) -> i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
    jfm := jr_enter();
    jbody: {
        l_allBinaryTiledLayer: i64 = jr_own(jm_getAllBinaryTiledLayer_0(this)); defer jr_ldrop(&l_allBinaryTiledLayer);
        jr_tpop(jfm);
        if jexc != 0 { return 0; }
        { return jr_ret(RaceTrackGeographicMap__m_getCellPositionAtXYNoThrow_2(this, ji(l_x + (jx(jm_getXP_0(l_allBinaryTiledLayer)) or_break jbody)), ji(l_y + (jx(jm_getYP_0(l_allBinaryTiledLayer)) or_break jbody))), jfm); }
    }
    return 0;
}

